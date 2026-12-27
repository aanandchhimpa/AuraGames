/// Checks the ids inside one case: no id twice, and every id that is named
/// exists.
library;

import '../condition/condition.dart';
import '../json/json_reader.dart';
import 'basics.dart';
import 'case_file.dart';
import 'deduction.dart';
import 'goals.dart';
import 'places.dart';
import 'reading_checks.dart';
import 'strips.dart';

/// All id problems of [caseFile]. Empty if there is none. It also checks a
/// few rules about fields that belong together, such as: a finding has at
/// least one pair, and a voice that is not a station has a ghost.
///
/// Each problem names [file] and the place, in the same form as an error of
/// reading: `h017.json: rooms[1].left names "attic", but there is no such
/// room`. Nothing is thrown, so one run shows all problems.
///
/// Not checked here, because they point out of the case: room pictures with
/// their patches and slots, picture files, text keys, the address, gestures,
/// keepsakes, office screens, and the files, chapters and addresses that a
/// condition names.
///
/// [boardStep] says that the case is the puzzle of a step of the big board.
/// Only there a pane may have `onlyKind`.
List<JsonDataException> findLinkProblems(
  CaseFile caseFile, {
  required String file,
  bool boardStep = false,
}) => (_Links(caseFile, file, boardStep)..check()).problems;

class _Links {
  _Links(this.c, this.file, this.boardStep);

  final CaseFile c;
  final String file;
  final bool boardStep;
  final List<JsonDataException> problems = [];

  final Set<String> people = {};
  final Set<String> ghosts = {};
  final Set<String> rooms = {};
  final Set<String> closeUps = {};
  final Set<String> hotspots = {};
  final Set<String> items = {};
  final Set<String> cards = {};
  final Set<String> findings = {};
  final Set<String> circuits = {};
  final Set<String> emf = {};
  final Set<String> puzzles = {};
  final Set<String> panes = {};
  final Set<String> triggers = {};
  final Set<String> beliefs = {};

  late final Set<String> places = {...rooms, ...closeUps};
  late final Set<String> proofs = {...cards, ...findings};

  void problem(String place, String text) =>
      problems.add(JsonDataException(file, place, text));

  /// Notes the id at [place]. Ids that share [seen] must all differ.
  void define(
    String place,
    String id,
    Map<String, String> seen, [
    Set<String>? into,
  ]) {
    final first = seen[id];
    if (first != null) {
      problem(place, 'is "$id", but this id is already used at $first');
    } else {
      seen[id] = place;
    }
    into?.add(id);
  }

  /// Reports [id] at [place] if it is not one of [known].
  void link(String place, String? id, Set<String> known, String what) {
    if (id != null && !known.contains(id)) {
      problem(place, 'names "$id", but there is no such $what');
    }
  }

  void linkAll(String place, List<String> ids, Set<String> known, String what) {
    for (var i = 0; i < ids.length; i++) {
      link('$place[$i]', ids[i], known, what);
    }
  }

  void proof(String place, String? id) =>
      link(place, id, proofs, 'card or finding');

  void pair(String place, Pair pair) {
    proof('$place[0]', pair.a);
    proof('$place[1]', pair.b);
    if (pair.a == pair.b) {
      problem(place, 'pairs "${pair.a}" with itself');
    }
  }

  void gains(String place, List<Gain> gives) {
    for (var i = 0; i < gives.length; i++) {
      final gain = gives[i];
      switch (gain.kind) {
        case GainKind.item:
          link('$place[$i].id', gain.id, items, 'item');
        case GainKind.card:
          link('$place[$i].id', gain.id, cards, 'card');
        // Reading has checked that it is a name of Equipment.
        case GainKind.equipment:
          break;
      }
    }
  }

  void cond(String place, Cond cond) {
    switch (cond) {
      case AllOf(:final of):
        for (var i = 0; i < of.length; i++) {
          this.cond('$place.all[$i]', of[i]);
        }
      case AnyOf(:final of):
        for (var i = 0; i < of.length; i++) {
          this.cond('$place.any[$i]', of[i]);
        }
      case HasItem(:final id):
        link('$place.hasItem', id, items, 'item');
      case HasCard(:final id):
        link('$place.hasCard', id, cards, 'card');
      case HasFinding(:final id):
        link('$place.hasFinding', id, findings, 'finding');
      case PaneLit(:final id):
        link('$place.paneLit', id, panes, 'pane');
      case PuzzleDone(:final id):
        link('$place.puzzleDone', id, puzzles, 'puzzle');
      case SwitchIs(:final id):
        link('$place.switchIs[0]', id, circuits, 'circuit');
      case RoomVisited(:final id):
        link('$place.roomVisited', id, rooms, 'room');
      case TriggerFired(:final id):
        link('$place.triggerFired', id, triggers, 'trigger');
      case CardStamped(:final id):
        link('$place.cardStamped', id, cards, 'card');
      case HotspotTapped(:final id):
        link('$place.hotspotTapped', id, hotspots, 'hotspot');
      // These ask about the case as a whole or about the world.
      case FarewellStep() || FarewellDone():
        if (c.farewell == null) {
          final key = cond is FarewellDone ? 'farewellDone' : 'farewellStep';
          problem('$place.$key', 'is asked, but the case has no Farewell');
        }
      case FindingsAtLeast(:final atLeast):
        if (atLeast > findings.length) {
          problem(
            '$place.findingsAtLeast',
            'is $atLeast, but the case has only ${findings.length} findings',
          );
        }
      case Always() ||
          FileFinished() ||
          ChapterOpen() ||
          FinishedAtAddress() ||
          HasEquipment():
        break;
    }
  }

  void check() {
    defineAll();
    checkCase();
    checkPlaces();
    checkCardsAndReadings();
    checkDeduction();
    checkGoalsAndEnd();
  }

  /// First all ids, so that a link may point forwards.
  void defineAll() {
    final seenPeople = <String, String>{};
    for (var i = 0; i < c.people.length; i++) {
      define('people[$i].id', c.people[i].id, seenPeople, people);
      final seenFacts = <String, String>{};
      final facts = c.people[i].facts;
      for (var j = 0; j < facts.length; j++) {
        define('people[$i].facts[$j].id', facts[j].id, seenFacts);
      }
    }
    final seenGhosts = <String, String>{};
    for (var i = 0; i < c.ghosts.length; i++) {
      define('ghosts[$i].id', c.ghosts[i].id, seenGhosts, ghosts);
    }

    // A room and a close-up are both a place, so they share their ids.
    final seenPlaces = <String, String>{};
    final seenHotspots = <String, String>{};
    void defineHotspots(String place, List<Hotspot> list) {
      for (var j = 0; j < list.length; j++) {
        define('$place.hotspots[$j].id', list[j].id, seenHotspots, hotspots);
      }
    }

    for (var i = 0; i < c.rooms.length; i++) {
      define('rooms[$i].id', c.rooms[i].id, seenPlaces, rooms);
      defineHotspots('rooms[$i]', c.rooms[i].hotspots);
    }
    for (var i = 0; i < c.closeUps.length; i++) {
      define('closeUps[$i].id', c.closeUps[i].id, seenPlaces, closeUps);
      defineHotspots('closeUps[$i]', c.closeUps[i].hotspots);
    }

    final seenItems = <String, String>{};
    for (var i = 0; i < c.items.length; i++) {
      define('items[$i].id', c.items[i].id, seenItems, items);
    }
    // A finding is a new card, so cards and findings share their ids.
    final seenProofs = <String, String>{};
    for (var i = 0; i < c.cards.length; i++) {
      define('cards[$i].id', c.cards[i].id, seenProofs, cards);
    }
    for (var i = 0; i < c.findings.length; i++) {
      define('findings[$i].id', c.findings[i].id, seenProofs, findings);
    }

    void defineList(String key, Iterable<String> ids, [Set<String>? into]) {
      final seen = <String, String>{};
      var i = 0;
      for (final id in ids) {
        define('$key[${i++}].id', id, seen, into);
      }
    }

    defineList('circuits', c.circuits.map((x) => x.id), circuits);
    defineList('emf', c.emf.map((x) => x.id), emf);
    defineList('uv', c.uv.map((x) => x.id));
    defineList('voices', c.voices.map((x) => x.id));
    defineList('glass', c.glass.map((x) => x.id));
    defineList('puzzles', c.puzzles.map((x) => x.id), puzzles);
    defineList('panes', c.panes.map((x) => x.id), panes);
    defineList('goals', c.goals.map((x) => x.id));
    defineList('triggers', c.triggers.map((x) => x.id), triggers);
    defineList('handbookPages', c.handbookPages.map((x) => x.id));
    final farewell = c.farewell;
    if (farewell != null) {
      defineList('farewell.setup', farewell.setup.map((x) => x.id));
      defineList(
        'farewell.beliefs',
        farewell.beliefs.map((x) => x.id),
        beliefs,
      );
      defineList('farewell.choices', farewell.choices.map((x) => x.id));
    }

    // An id that was retired is never used again (03, section 5.12).
    final seenRetired = <String, String>{};
    for (var i = 0; i < c.retired.length; i++) {
      final id = c.retired[i].id;
      define('retired[$i].id', id, seenRetired);
      final inUse = seenProofs[id] ?? seenItems[id];
      if (inUse != null) {
        problem(
          'retired[$i].id',
          'is "$id", but this id is still used at $inUse',
        );
      }
    }
  }

  /// A parcel is one workbench and one pane. A second-hand object and a
  /// step of the big board have the same form.
  void checkParcel() {
    if (c.kind != CaseKind.parcel) return;
    if (c.rooms.length != 1) {
      problem(
        'rooms',
        'has ${c.rooms.length} rooms, but a parcel has exactly one room: '
            'its workbench',
      );
    }
    if (c.panes.length != 1) {
      problem(
        'panes',
        'has ${c.panes.length} panes, but a parcel has exactly one pane',
      );
    }
    if (c.address != null) {
      problem('address', 'is given, but a parcel has no address');
    }
    if (c.farewell != null) {
      problem('farewell', 'is given, but a parcel has no Farewell');
    }
  }

  void checkCase() {
    checkParcel();
    cond('opensWhen', c.opensWhen);
    cond('askingOpens', c.askingOpens);
    link('startRoom', c.startRoom, rooms, 'room');
    for (var i = 0; i < c.ghosts.length; i++) {
      final ghost = c.ghosts[i];
      link('ghosts[$i].personId', ghost.personId, people, 'person');
      if (ghost.beats == 0 && c.showBeats) {
        problem(
          'ghosts[$i].beats',
          'is 0, but showBeats is true: a ghost without beats is for a '
              'case that shows none',
        );
      }
      final belief = ghost.falseBeliefCard;
      link('ghosts[$i].falseBeliefCard', belief, cards, 'card');
      final said =
          c.voices.any((v) => v.ghost == ghost.id && v.card == belief) ||
          c.answers.any((a) => a.ghost == ghost.id && a.card == belief);
      if (belief != null && cards.contains(belief) && !said) {
        problem(
          'ghosts[$i].falseBeliefCard',
          'is "$belief", but no voice and no answer of this ghost gives '
              'this card',
        );
      }
    }
    // With the radio as a main tool, the conflict of memory and trace
    // needs a belief that the radio gives.
    if (c.mainTools.contains(ToolId.radio) &&
        c.ghosts.isNotEmpty &&
        c.ghosts.every((g) => g.falseBeliefCard == null)) {
      problem(
        'ghosts',
        'has no falseBeliefCard, but the radio is a main tool: at least '
            'one ghost must have one',
      );
    }
    for (var i = 0; i < c.people.length; i++) {
      final facts = c.people[i].facts;
      for (var j = 0; j < facts.length; j++) {
        proof('people[$i].facts[$j].shownBy', facts[j].shownBy);
      }
    }
    final kept = {...proofs, ...items};
    for (var i = 0; i < c.retired.length; i++) {
      link(
        'retired[$i].becomes',
        c.retired[i].becomes,
        kept,
        'card, item or finding',
      );
    }
  }

  void checkPlaces() {
    for (var i = 0; i < c.rooms.length; i++) {
      final room = c.rooms[i];
      final at = 'rooms[$i]';
      link('$at.left', room.left, rooms, 'room');
      link('$at.right', room.right, rooms, 'room');
      cond('$at.opensWhen', room.opensWhen);
      for (var j = 0; j < room.statesOn.length; j++) {
        cond('$at.statesOn[$j].when', room.statesOn[j].when);
      }
      for (var j = 0; j < room.objects.length; j++) {
        cond('$at.objects[$j].when', room.objects[j].when);
      }
      checkHotspots(at, room.hotspots);
    }
    for (var i = 0; i < c.closeUps.length; i++) {
      final closeUp = c.closeUps[i];
      link('closeUps[$i].parentRoom', closeUp.parentRoom, rooms, 'room');
      final seenPatches = <String, String>{};
      final patches = <String>{};
      for (var j = 0; j < closeUp.states.length; j++) {
        define(
          'closeUps[$i].states[$j].id',
          closeUp.states[j].id,
          seenPatches,
          patches,
        );
      }
      for (var j = 0; j < closeUp.statesOn.length; j++) {
        final rule = closeUp.statesOn[j];
        final at = 'closeUps[$i].statesOn[$j]';
        link('$at.patch', rule.patch, patches, 'state patch in this close-up');
        cond('$at.when', rule.when);
      }
      checkHotspots('closeUps[$i]', closeUp.hotspots);
    }
    for (var i = 0; i < c.items.length; i++) {
      final item = c.items[i];
      final at = 'items[$i]';
      linkAll('$at.usedAt', item.usedAt, hotspots, 'hotspot');
      link('$at.opensPuzzle', item.opensPuzzle, puzzles, 'puzzle');
      if (item.opensPuzzle != null && item.usedAt.isEmpty) {
        problem(
          '$at.opensPuzzle',
          'is given, but usedAt is empty: the item opens the puzzle at a '
              'hotspot',
        );
      }
      link('$at.combinesWith', item.combinesWith, items, 'item');
      link('$at.makes', item.makes, items, 'item');
      gains('$at.examineGives', item.examineGives);
      final partnerId = item.combinesWith;
      if (partnerId == null && item.makes != null) {
        problem('$at.makes', 'is given, but combinesWith is missing');
      } else if (partnerId != null && item.makes == null) {
        problem('$at.combinesWith', 'is given, but makes is missing');
      } else if (partnerId == item.id) {
        problem('$at.combinesWith', 'combines "${item.id}" with itself');
      } else if (partnerId != null) {
        // If the partner names this item back, both must make the same.
        final j = c.items.indexWhere((other) => other.id == partnerId);
        if (j > i &&
            c.items[j].combinesWith == item.id &&
            c.items[j].makes != null &&
            c.items[j].makes != item.makes) {
          problem(
            'items[$j].makes',
            'is "${c.items[j].makes}", but the partner at $at.makes says '
                '"${item.makes}"',
          );
        }
      }
    }
  }

  void checkHotspots(String place, List<Hotspot> list) {
    for (var j = 0; j < list.length; j++) {
      final hotspot = list[j];
      final at = '$place.hotspots[$j]';
      final (known, what) = switch (hotspot.kind) {
        HotspotKind.container => (closeUps, 'close-up'),
        HotspotKind.lock || HotspotKind.machine => (puzzles, 'puzzle'),
        HotspotKind.door => (rooms, 'room'),
        HotspotKind.switchKind => (circuits, 'circuit'),
        // The target of a screen is an office screen. A story thing and an
        // item have no target: see above.
        HotspotKind.screen ||
        HotspotKind.story ||
        HotspotKind.item => (null, ''),
      };
      if (hotspot.target != null &&
          (hotspot.kind == HotspotKind.story ||
              hotspot.kind == HotspotKind.item)) {
        problem(
          '$at.target',
          'is "${hotspot.target}", but a hotspot of kind '
              '${hotspot.kind.name} has no target. A tap that does '
              'something is a trigger with hotspotTapped',
        );
      }
      if (known != null) {
        if (hotspot.target != null) {
          link('$at.target', hotspot.target, known, what);
        } else if (hotspot.kind != HotspotKind.lock) {
          problem(
            '$at.target',
            'is missing: a hotspot of kind ${hotspot.kind.name} must name '
                'a $what',
          );
        } else if (hotspot.needsItem == null && hotspot.needs is Always) {
          // A lock opens with a puzzle, with a key, or when something
          // has happened.
          problem(
            at,
            'is a lock that nothing opens: it needs a target puzzle, '
            'a needsItem or a needs condition',
          );
        }
      }
      cond('$at.activeWhen', hotspot.activeWhen);
      cond('$at.needs', hotspot.needs);
      link('$at.needsItem', hotspot.needsItem, items, 'item');
      for (final item in c.items) {
        if (item.id == hotspot.needsItem && !item.usedAt.contains(hotspot.id)) {
          problem(
            '$at.needsItem',
            'is "${item.id}", but this item does not name "${hotspot.id}" '
                'in usedAt',
          );
        }
      }
      gains('$at.gives', hotspot.gives);
      // Two things on one area: a tap could reach only one of them. The
      // exception is a lock or machine and the thing behind it.
      for (var k = 0; k < j; k++) {
        final other = list[k];
        if (hotspot.area.overlaps(other.area) &&
            !hotspot.isBehind(other) &&
            !other.isBehind(hotspot)) {
          problem(
            '$at.area',
            'overlaps the area of "${other.id}" at $place.hotspots[$k]. '
                'Only a lock or machine and the thing behind its puzzle '
                'may share an area',
          );
        }
      }
    }
  }

  void checkCardsAndReadings() {
    for (var i = 0; i < c.cards.length; i++) {
      final card = c.cards[i];
      final at = 'cards[$i]';
      link('$at.room', card.room, rooms, 'room');
      link('$at.replaces', card.replaces, cards, 'card');
      proof('$at.nameChange', card.nameChange);
      if (card.replaces == card.id) {
        problem('$at.replaces', 'is "${card.id}", the card itself');
      }
      if (card.nameChange == card.id) {
        problem('$at.nameChange', 'is "${card.id}", the card itself');
      }
    }
    // A strip card comes from one source. So what a right stamp says is
    // known (stripTruth).
    final stripFrom = <String, (String, StripTruth)>{};
    void strip(String place, String? card, StripTruth truth) {
      if (card == null) return;
      final first = stripFrom[card];
      if (first == null) {
        stripFrom[card] = (place, truth);
      } else if (first.$2 != truth) {
        problem(
          place,
          'is "$card", but ${first.$1} gives this card already, with '
          'another feeling, other beats or another hum',
        );
      }
    }

    for (var i = 0; i < c.emf.length; i++) {
      final source = c.emf[i];
      final at = 'emf[$i]';
      strip('$at.card', source.card, sourceTruth(c, source, hum: false));
      strip('$at.humCard', source.humCard, sourceTruth(c, source, hum: true));
      link('$at.place', source.place, places, 'room or close-up');
      link('$at.ghost', source.ghost, ghosts, 'ghost');
      link('$at.humCircuit', source.humCircuit, circuits, 'circuit');
      link('$at.card', source.card, cards, 'card');
      link('$at.humCard', source.humCard, cards, 'card');
      checkSourceAlone(source, at, problem);
      cond('$at.activeWhen', source.activeWhen);
    }
    for (var i = 0; i < c.uv.length; i++) {
      final trace = c.uv[i];
      final at = 'uv[$i]';
      link('$at.place', trace.place, places, 'room or close-up');
      for (var j = 0; j < trace.layers.length; j++) {
        link('$at.layers[$j].person', trace.layers[j].person, people, 'person');
      }
      link('$at.card', trace.card, cards, 'card');
      cond('$at.activeWhen', trace.activeWhen);
    }
    for (var i = 0; i < c.voices.length; i++) {
      final voice = c.voices[i];
      final at = 'voices[$i]';
      link('$at.ghost', voice.ghost, ghosts, 'ghost');
      if (voice.isStation && voice.ghost != null) {
        problem('$at.ghost', 'is given, but a station is not a ghost');
      } else if (!voice.isStation && voice.ghost == null) {
        problem(
          '$at.ghost',
          'is missing: a voice that is not a station needs one',
        );
      }
      if (!voice.isStation && voice.card == null) {
        problem(
          '$at.card',
          'is missing: a voice that is not a station needs one',
        );
      }
      linkAll('$at.rooms', voice.rooms, rooms, 'room');
      linkAll('$at.weakRooms', voice.weakRooms, rooms, 'room');
      if (voice.weakRooms.isNotEmpty && voice.rooms.isEmpty) {
        problem(
          '$at.weakRooms',
          'is given, but rooms is empty: a voice is clear in at least one '
              'room',
        );
      }
      for (var j = 0; j < voice.weakRooms.length; j++) {
        if (voice.weakRooms.indexOf(voice.weakRooms[j]) < j) {
          problem(
            '$at.weakRooms[$j]',
            'is "${voice.weakRooms[j]}", but this room is already in the '
                'list',
          );
        }
        if (voice.isStation) {
          problem(
            '$at.weakRooms',
            'is given, but a station is the same in every room',
          );
          break;
        }
        if (voice.rooms.contains(voice.weakRooms[j])) {
          problem(
            '$at.weakRooms[$j]',
            'is "${voice.weakRooms[j]}", but the voice is clear in this room',
          );
        }
      }
      checkVoiceAlone(voice, at, problem);
      link('$at.card', voice.card, cards, 'card');
      if (voice.isStation && voice.askLimit != null) {
        problem('$at.askLimit', 'is given, but a station answers no questions');
      }
      cond('$at.activeWhen', voice.activeWhen);
    }
    final asked = <String, String>{};
    for (var i = 0; i < c.answers.length; i++) {
      final answer = c.answers[i];
      final at = 'answers[$i]';
      final question =
          '${answer.ghost}/${answer.about}/${answer.question.name}';
      final first = asked[question];
      if (first != null) {
        problem(
          at,
          'asks ghost "${answer.ghost}" the question '
          '${answer.question.name} about "${answer.about}", but $first '
          'answers this already',
        );
      } else {
        asked[question] = at;
      }
      link('$at.ghost', answer.ghost, ghosts, 'ghost');
      proof('$at.about', answer.about);
      link('$at.card', answer.card, cards, 'card');
      cond('$at.activeWhen', answer.activeWhen);
    }
    for (var i = 0; i < c.glass.length; i++) {
      final view = c.glass[i];
      final at = 'glass[$i]';
      link('$at.place', view.place, places, 'room or close-up');
      link('$at.card', view.card, cards, 'card');
      cond('$at.activeWhen', view.activeWhen);
    }
    for (var i = 0; i < c.puzzles.length; i++) {
      final puzzle = c.puzzles[i];
      final at = 'puzzles[$i]';
      linkAll('$at.clueCards', puzzle.clueCards, cards, 'card');
      linkAll('$at.clueHotspots', puzzle.clueHotspots, hotspots, 'hotspot');
      cond('$at.opensWhen', puzzle.opensWhen);
      gains('$at.gives', puzzle.gives);
    }
  }

  void checkDeduction() {
    for (var i = 0; i < c.findings.length; i++) {
      final finding = c.findings[i];
      final pairs = finding.pairs;
      if (pairs.isEmpty) {
        problem('findings[$i].pairs', 'is empty: nothing makes this finding');
      }
      for (var j = 0; j < pairs.length; j++) {
        pair('findings[$i].pairs[$j]', pairs[j]);
        if (pairs[j].has(finding.id)) {
          problem(
            'findings[$i].pairs[$j]',
            'holds "${finding.id}", the finding itself',
          );
        }
      }
    }
    for (var i = 0; i < c.pairNotes.length; i++) {
      final note = c.pairNotes[i];
      pair('pairNotes[$i].pair', note.pair);
      if (note.result == PairResult.ownLine && note.line == null) {
        problem(
          'pairNotes[$i].line',
          'is missing: a pair note with the result ownLine must name its '
              'line',
        );
      }
    }
    checkPairNames();
    for (var i = 0; i < c.panes.length; i++) {
      final pane = c.panes[i];
      final at = 'panes[$i]';
      cond('$at.opensWhen', pane.opensWhen);
      final answers = <String>{};
      final seen = <String, String>{};
      for (var j = 0; j < pane.answers.length; j++) {
        final answer = pane.answers[j];
        define('$at.answers[$j].id', answer.id, seen, answers);
        link('$at.answers[$j].personId', answer.personId, people, 'person');
      }
      link('$at.right', pane.right, answers, 'answer in this pane');
      proof('$at.firstProof', pane.firstProof);
      if (pane.onlyKind != null && !boardStep) {
        problem(
          '$at.onlyKind',
          'is given, but only a step of the big board may use proofs of '
              'one kind',
        );
      }
      for (var j = 0; j < pane.crossOuts.length; j++) {
        final crossOut = pane.crossOuts[j];
        link(
          '$at.crossOuts[$j].answer',
          crossOut.answer,
          answers,
          'answer in this pane',
        );
        if (crossOut.answer == pane.right) {
          problem(
            '$at.crossOuts[$j].answer',
            'is "${pane.right}", the right answer of this pane',
          );
        }
        linkAll(
          '$at.crossOuts[$j].needs',
          crossOut.needs,
          proofs,
          'card or finding',
        );
      }
      for (var j = 0; j < pane.validPairs.length; j++) {
        pair('$at.validPairs[$j]', pane.validPairs[j]);
      }
      for (var j = 0; j < pane.natural.length; j++) {
        pair('$at.natural[$j].pair', pane.natural[j].pair);
        link(
          '$at.natural[$j].forAnswer',
          pane.natural[j].forAnswer,
          answers,
          'answer in this pane',
        );
      }
    }
  }

  /// The text key of a pair line joins two ids with `_` (03, section 8.4).
  /// Two pairs must not give the same name, as `a_b` + `c` and `a` + `b_c`
  /// would.
  void checkPairNames() {
    final ids = [
      for (final card in c.cards) card.id,
      for (final finding in c.findings) finding.id,
    ];
    if (!ids.any((id) => id.contains('_'))) return;
    final seen = <String, String>{};
    for (var i = 0; i < ids.length; i++) {
      for (var j = i + 1; j < ids.length; j++) {
        if (ids[i] == ids[j]) continue;
        final name = '${ids[i]}_${ids[j]}';
        final pair = '"${ids[i]}" with "${ids[j]}"';
        final first = seen[name];
        if (first != null) {
          problem(
            'cards',
            'has two pairs with the same text key "$name": $first, and '
                '$pair',
          );
        } else {
          seen[name] = pair;
        }
      }
    }
  }

  void checkGoalsAndEnd() {
    for (var i = 0; i < c.goals.length; i++) {
      final goal = c.goals[i];
      final at = 'goals[$i]';
      cond('$at.activeWhen', goal.activeWhen);
      cond('$at.doneWhen', goal.doneWhen);
      final (known, what, mustName) = switch (goal.about) {
        GoalFor.room => (rooms, 'room', false),
        GoalFor.hotspot => (hotspots, 'hotspot', false),
        GoalFor.card => (cards, 'card', false),
        GoalFor.puzzle => (puzzles, 'puzzle', true),
        GoalFor.finding => (findings, 'finding', true),
        GoalFor.pane => (panes, 'pane', true),
        GoalFor.belief => (beliefs, 'belief', true),
        // The whole Farewell. There is one, so nothing is named.
        GoalFor.farewell => (const <String>{}, 'Farewell', false),
      };
      if (goal.about == GoalFor.farewell) {
        if (goal.aboutId != null) {
          problem(
            '$at.aboutId',
            'is "${goal.aboutId}", but a goal about the Farewell names '
                'nothing',
          );
        }
        if (c.farewell == null) {
          problem('$at.about', 'is farewell, but the case has no Farewell');
        }
      } else {
        link('$at.aboutId', goal.aboutId, known, what);
      }
      if (mustName && goal.aboutId == null) {
        problem('$at.aboutId', 'is missing: a goal about a $what must name it');
      }
      link('$at.placeRoom', goal.placeRoom, rooms, 'room');
    }
    for (var i = 0; i < c.triggers.length; i++) {
      final trigger = c.triggers[i];
      cond('triggers[$i].when', trigger.when);
      for (var j = 0; j < trigger.effects.length; j++) {
        final at = 'triggers[$i].effects[$j]';
        switch (trigger.effects[j]) {
          case GiveCard(:final id):
            link('$at.giveCard', id, cards, 'card');
          case GiveItem(:final id):
            link('$at.giveItem', id, items, 'item');
          case SetSwitch(:final id):
            link('$at.setSwitch[0]', id, circuits, 'circuit');
          case GhostSign(:final room):
            link('$at.ghostSign[0]', room, rooms, 'room');
          case LimitTaps(hotspots: final ids):
            linkAll('$at.limitTaps', ids, hotspots, 'hotspot');
          // These name text, pictures, screens or equipment.
          case ShowDialogue() ||
              Say() ||
              ShowStoryPicture() ||
              OpenHandbook() ||
              OpenScreen() ||
              GiveEquipment() ||
              FreeTaps():
            break;
        }
      }
    }
    for (var i = 0; i < c.handbookPages.length; i++) {
      cond('handbookPages[$i].opensWhen', c.handbookPages[i].opensWhen);
    }
    final farewell = c.farewell;
    if (farewell != null) {
      link('farewell.room', farewell.room, rooms, 'room');
      // With a ghost or with one living person, never with both or neither.
      final living = farewell.livingPerson;
      link('farewell.livingPerson', living, people, 'person');
      if (living == null && c.ghosts.isEmpty) {
        problem(
          'farewell.livingPerson',
          'is missing: the case has no ghost, so the Farewell must name a '
              'living person',
        );
      } else if (living != null && c.ghosts.isNotEmpty) {
        problem(
          'farewell.livingPerson',
          'is "$living", but the case has a ghost. A Farewell is with a '
              'ghost or with one living person, not with both',
        );
      }
      linkAll('farewell.items', farewell.items, items, 'item');
      for (var i = 0; i < farewell.items.length; i++) {
        if (farewell.items.indexOf(farewell.items[i]) < i) {
          problem(
            'farewell.items[$i]',
            'is "${farewell.items[i]}", but this item is already in the list',
          );
        }
      }
      link('farewell.ghost', farewell.ghost, ghosts, 'ghost');
      if (living != null && farewell.ghost != null) {
        problem(
          'farewell.ghost',
          'is given, but this Farewell is with a living person',
        );
      }
      for (var i = 0; i < farewell.beliefs.length; i++) {
        final belief = farewell.beliefs[i];
        final at = 'farewell.beliefs[$i].ghost';
        link(at, belief.ghost, ghosts, 'ghost');
        if (living != null && belief.ghost != null) {
          problem(at, 'is given, but this Farewell is with a living person');
        } else if (c.ghosts.length > 1 &&
            belief.ghost == null &&
            farewell.ghost == null) {
          problem(
            at,
            'is missing: the case has ${c.ghosts.length} ghosts, so the '
            'belief or the Farewell must name the ghost that speaks',
          );
        }
      }
      for (var i = 0; i < farewell.setup.length; i++) {
        final step = farewell.setup[i];
        final seen = <String>{};
        for (var j = 0; j < step.options.length; j++) {
          if (!seen.add(step.options[j])) {
            problem(
              'farewell.setup[$i].options[$j]',
              'is "${step.options[j]}", but this option is already in the '
                  'list',
            );
          }
        }
        link(
          'farewell.setup[$i].right',
          step.right,
          step.options.toSet(),
          'option in this step',
        );
      }
      for (var i = 0; i < farewell.beliefs.length; i++) {
        linkAll(
          'farewell.beliefs[$i].rightCards',
          farewell.beliefs[i].rightCards,
          proofs,
          'card or finding',
        );
      }
    }
    cond('ending.kindTruthWhen', c.ending.kindTruthWhen);
    final seven = c.ending.sevenBeatSource;
    link('ending.sevenBeatSource', seven, emf, 'EMF source');
    for (final source in c.emf) {
      if (source.id == seven && source.beats != 7) {
        problem(
          'ending.sevenBeatSource',
          'names "$seven", but the beats of this EMF source are '
              '${source.beats ?? 'not given'}, not 7',
        );
      }
    }
  }
}
