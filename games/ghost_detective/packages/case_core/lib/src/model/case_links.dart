/// Checks the ids inside one case: no id twice, and every id that is named
/// exists.
library;

import '../condition/condition.dart';
import '../json/json_reader.dart';
import 'case_file.dart';
import 'deduction.dart';
import 'goals.dart';
import 'places.dart';

/// All id problems of [caseFile]. Empty if there is none.
///
/// Each problem names [file] and the place, in the same form as an error of
/// reading: `h017.json: rooms[1].left names "attic", but there is no such
/// room`. Nothing is thrown, so one run shows all problems.
///
/// Not checked here, because they point out of the case: room pictures with
/// their patches and slots, picture files, text keys, the address, gestures,
/// keepsakes, office screens, and the files, chapters and addresses that a
/// condition names.
List<JsonDataException> findLinkProblems(
  CaseFile caseFile, {
  required String file,
}) => (_Links(caseFile, file)..check()).problems;

class _Links {
  _Links(this.c, this.file);

  final CaseFile c;
  final String file;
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
  }

  void gains(String place, List<Gain> gives) {
    for (var i = 0; i < gives.length; i++) {
      final gain = gives[i];
      switch (gain.kind) {
        case GainKind.item:
          link('$place[$i].id', gain.id, items, 'item');
        case GainKind.card:
          link('$place[$i].id', gain.id, cards, 'card');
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
      // These ask about the case as a whole or about the world.
      case Always() ||
          FarewellStep() ||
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

  void checkCase() {
    cond('opensWhen', c.opensWhen);
    cond('askingOpens', c.askingOpens);
    link('startRoom', c.startRoom, rooms, 'room');
    for (var i = 0; i < c.ghosts.length; i++) {
      link('ghosts[$i].personId', c.ghosts[i].personId, people, 'person');
    }
    for (var i = 0; i < c.people.length; i++) {
      final facts = c.people[i].facts;
      for (var j = 0; j < facts.length; j++) {
        link(
          'people[$i].facts[$j].shownByCard',
          facts[j].shownByCard,
          cards,
          'card',
        );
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
      checkHotspots('closeUps[$i]', closeUp.hotspots);
    }
    for (var i = 0; i < c.items.length; i++) {
      final item = c.items[i];
      final at = 'items[$i]';
      linkAll('$at.usedAt', item.usedAt, hotspots, 'hotspot');
      link('$at.combinesWith', item.combinesWith, items, 'item');
      link('$at.makes', item.makes, items, 'item');
      gains('$at.examineGives', item.examineGives);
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
        // item have no target.
        HotspotKind.screen ||
        HotspotKind.story ||
        HotspotKind.item => (null, ''),
      };
      if (known != null) {
        if (hotspot.target == null) {
          problem(
            '$at.target',
            'is missing: a hotspot of kind ${hotspot.kind.name} must name '
                'a $what',
          );
        }
        link('$at.target', hotspot.target, known, what);
      }
      cond('$at.activeWhen', hotspot.activeWhen);
      cond('$at.needs', hotspot.needs);
      link('$at.needsItem', hotspot.needsItem, items, 'item');
      gains('$at.gives', hotspot.gives);
    }
  }

  void checkCardsAndReadings() {
    for (var i = 0; i < c.cards.length; i++) {
      final card = c.cards[i];
      final at = 'cards[$i]';
      link('$at.room', card.room, rooms, 'room');
      link('$at.replaces', card.replaces, cards, 'card');
      link('$at.nameChange', card.nameChange, findings, 'finding');
    }
    for (var i = 0; i < c.emf.length; i++) {
      final source = c.emf[i];
      final at = 'emf[$i]';
      link('$at.place', source.place, places, 'room or close-up');
      link('$at.ghost', source.ghost, ghosts, 'ghost');
      link('$at.humCircuit', source.humCircuit, circuits, 'circuit');
      link('$at.card', source.card, cards, 'card');
      link('$at.humCard', source.humCard, cards, 'card');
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
      linkAll('$at.rooms', voice.rooms, rooms, 'room');
      final pieces = <int, String>{};
      for (var j = 0; j < voice.pieces.length; j++) {
        final id = voice.pieces[j].id;
        final first = pieces[id];
        if (first != null) {
          problem(
            '$at.pieces[$j].id',
            'is $id, but this id is already used at $first',
          );
        } else {
          pieces[id] = '$at.pieces[$j].id';
        }
      }
      for (var j = 0; j < voice.order.length; j++) {
        if (!pieces.containsKey(voice.order[j])) {
          problem(
            '$at.order[$j]',
            'names ${voice.order[j]}, but there is no such piece',
          );
        }
      }
      link('$at.card', voice.card, cards, 'card');
      cond('$at.activeWhen', voice.activeWhen);
    }
    for (var i = 0; i < c.answers.length; i++) {
      final answer = c.answers[i];
      final at = 'answers[$i]';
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
      cond('$at.opensWhen', puzzle.opensWhen);
      gains('$at.gives', puzzle.gives);
    }
  }

  void checkDeduction() {
    for (var i = 0; i < c.findings.length; i++) {
      final pairs = c.findings[i].pairs;
      for (var j = 0; j < pairs.length; j++) {
        pair('findings[$i].pairs[$j]', pairs[j]);
      }
    }
    for (var i = 0; i < c.pairNotes.length; i++) {
      pair('pairNotes[$i].pair', c.pairNotes[i].pair);
    }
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
      for (var j = 0; j < pane.crossOuts.length; j++) {
        final crossOut = pane.crossOuts[j];
        link(
          '$at.crossOuts[$j].answer',
          crossOut.answer,
          answers,
          'answer in this pane',
        );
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

  void checkGoalsAndEnd() {
    for (var i = 0; i < c.goals.length; i++) {
      final goal = c.goals[i];
      final at = 'goals[$i]';
      cond('$at.activeWhen', goal.activeWhen);
      cond('$at.doneWhen', goal.doneWhen);
      final (known, what) = switch (goal.about) {
        GoalFor.room => (rooms, 'room'),
        GoalFor.puzzle => (puzzles, 'puzzle'),
        GoalFor.finding => (findings, 'finding'),
        GoalFor.pane => (panes, 'pane'),
        GoalFor.belief => (beliefs, 'belief'),
      };
      link('$at.aboutId', goal.aboutId, known, what);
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
              ShowStoryPicture() ||
              OpenHandbook() ||
              OpenScreen() ||
              GiveEquipment() ||
              FreeTaps():
            break;
        }
      }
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
      for (var i = 0; i < farewell.setup.length; i++) {
        final step = farewell.setup[i];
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
    link('ending.sevenBeatSource', c.ending.sevenBeatSource, emf, 'EMF source');
  }
}
