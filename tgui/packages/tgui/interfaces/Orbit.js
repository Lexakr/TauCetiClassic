import { createSearch } from 'common/string';
import { useBackend, useLocalState } from '../backend';
import { Button, Divider, Flex, Icon, Input, Section } from '../components';
import { Window } from '../layouts';

const PATTERN_NUMBER = / \(([0-9]+)\)$/;

const ANTAG_LABELS = {
  'Abductor Agent': 'Агент абдукторов',
  'Abductor Scientist': 'Учёный абдукторов',
  'Abductor Assistant': 'Ассистент абдукторов',
  Abducted: 'Похищенный',
  'Cortical Borer': 'Кортикальный борер',
  'Blob Overmind': 'Сверхразум блоба',
  'Blob Cerebrate': 'Церебрат блоба',
  Blobbernaut: 'Блоббернавт',
  Changeling: 'Генокрад',
  Cultist: 'Культист',
  'Cult Harbinger': 'Предвестник культа',
  'Death Commando': 'Отряд смерти',
  Gangster: 'Гангстер',
  'Gangster Leader': 'Лидер банды',
  'Gangster Dealer': 'Дилер банды',
  'Head Revolutionary': 'Глава революции',
  'Malf AI': 'Сбойный ИИ',
  'Malf-Slaved Cyborg': 'Взломанный киборг',
  'Nuclear Operative': 'Ядерный оперативник',
  'Nuclear Operative Leader': 'Лидер ядерных оперативников',
  'Solo Nuclear Operative': 'Одиночный ядерный оперативник',
  'Space Ninja': 'Космический ниндзя',
  Prop: 'Проп',
  Revolutionary: 'Революционер',
  'Emergency Responder': 'Боец ОБР',
  Shadowling: 'Шедоулинг',
  Thrall: 'Раб шедоулинга',
  Slave: 'Раб',
  'OCD Officer': 'Офицер ОБОП',
  'Syndicate Commando': 'Коммандос Синдиката',
  Traitor: 'Предатель',
  'Traitor Wishgranter': 'Предатель (Исполнитель желаний)',
  'Traitor Syndbeacon': 'Предатель (Маяк Синдиката)',
  'Traitor Syndcall': 'Предатель (Вызов Синдиката)',
  TraitorChan: 'Предатель-генокрад',
  'Undercover Officer': 'Офицер под прикрытием',
  'Vox Raider': 'Вокс-налётчик',
  Wizard: 'Волшебник',
  'Wizard Apprentice': 'Ученик волшебника',
  Xenomorph: 'Ксеноморф',
  Replicator: 'Репликатор',
  Pirate: 'Пират',
  Prisoner: 'Заключённый',
  'Malf Drone': 'Сбойный дрон',
  'Space Trader': 'Космический торговец',
  Thief: 'Вор',
  Zombie: 'Зомби',
  Animal: 'Дикое животное',
  Custom: 'Особая роль',
  'USSP Soldier': 'Солдат СССП',
  'Security Officer': 'Офицер Службы Безопасности',
  Marine: 'Морпех',
  'Clown That Emags Things': 'Клоун с емагом',
};

const getAntagLabel = (name) => ANTAG_LABELS[name] || name;

const searchFor = (searchText) =>
  createSearch(searchText, (thing) => thing.name);

const compareString = (a, b) => (a < b ? -1 : a > b);

const compareNumberedText = (a, b) => {
  const aName = a.name;
  const bName = b.name;

  if (!aName || !bName) {
    return 0;
  }

  // Check if aName and bName are the same except for a number at the end
  // e.g. Medibot (2) and Medibot (3)
  const aNumberMatch = aName.match(PATTERN_NUMBER);
  const bNumberMatch = bName.match(PATTERN_NUMBER);

  if (
    aNumberMatch &&
    bNumberMatch &&
    aName.replace(PATTERN_NUMBER, '') === bName.replace(PATTERN_NUMBER, '')
  ) {
    const aNumber = parseInt(aNumberMatch[1], 10);
    const bNumber = parseInt(bNumberMatch[1], 10);

    return aNumber - bNumber;
  }

  return compareString(aName, bName);
};

const BasicSection = (props, context) => {
  const { act } = useBackend(context);
  const { searchText, source, title } = props;
  const things = source.filter(searchFor(searchText));
  things.sort(compareNumberedText);
  return (
    source.length > 0 && (
      <Section title={`${title} (${source.length})`}>
        {things.map((thing) => (
          <Button
            key={thing.name}
            content={thing.name}
            onClick={() =>
              act('orbit', {
                ref: thing.ref,
              })
            }
          />
        ))}
      </Section>
    )
  );
};

const OrbitedButton = (props, context) => {
  const { act } = useBackend(context);
  const { color, thing } = props;

  return (
    <Button
      color={color}
      onClick={() =>
        act('orbit', {
          ref: thing.ref,
        })
      }>
      {thing.name}
    </Button>
  );
};

export const Orbit = (props, context) => {
  const { act, data } = useBackend(context);
  const { alive, antagonists, dead, ghosts, misc, npcs } = data;

  const [searchText, setSearchText] = useLocalState(context, 'searchText', '');

  const collatedAntagonists = {};
  for (const antagonist of antagonists) {
    for (const anta of antagonist.antag) {
      if (collatedAntagonists[anta] === undefined) {
        collatedAntagonists[anta] = [];
      }
      collatedAntagonists[anta].push(antagonist);
    }
  }

  const sortedAntagonists = Object.entries(collatedAntagonists);
  sortedAntagonists.sort((a, b) => {
    return compareString(getAntagLabel(a[0]), getAntagLabel(b[0]));
  });

  const orbitMostRelevant = (searchText) => {
    for (const source of [
      sortedAntagonists.map(([_, antags]) => antags),
      alive,
      ghosts,
      dead,
      npcs,
      misc,
    ]) {
      const member = source
        .filter(searchFor(searchText))
        .sort(compareNumberedText)[0];
      if (member !== undefined) {
        act('orbit', { ref: member.ref });
        break;
      }
    }
  };

  return (
    <Window>
      <Window.Content scrollable>
        <Section>
          <Flex>
            <Flex.Item>
              <Icon name="search" mr={1} />
            </Flex.Item>
            <Flex.Item grow={1}>
              <Input
                placeholder="Поиск..."
                autoFocus
                fluid
                value={searchText}
                onInput={(_, value) => setSearchText(value)}
                onEnter={(_, value) => orbitMostRelevant(value)}
              />
            </Flex.Item>
            <Flex.Item>
              <Divider vertical />
            </Flex.Item>
            <Flex.Item>
              <Button
                inline
                color="transparent"
                tooltip="Обновить"
                tooltipPosition="bottom-start"
                icon="sync-alt"
                onClick={() => act('refresh')}
              />
            </Flex.Item>
          </Flex>
        </Section>
        {antagonists.length > 0 && (
          <Section title="Антагонисты">
            {sortedAntagonists.map(([name, antags]) => (
              <Section key={name} title={getAntagLabel(name)} level={2}>
                {antags
                  .filter(searchFor(searchText))
                  .sort(compareNumberedText)
                  .map((antag) => (
                    <OrbitedButton key={antag.name} color="bad" thing={antag} />
                  ))}
              </Section>
            ))}
          </Section>
        )}

        <Section title={`Живые (${alive.length})`}>
          {alive
            .filter(searchFor(searchText))
            .sort(compareNumberedText)
            .map((thing) => (
              <OrbitedButton key={thing.name} color="good" thing={thing} />
            ))}
        </Section>

        <Section title={`Призраки (${ghosts.length})`}>
          {ghosts
            .filter(searchFor(searchText))
            .sort(compareNumberedText)
            .map((thing) => (
              <OrbitedButton key={thing.name} color="grey" thing={thing} />
            ))}
        </Section>

        <BasicSection title="Мёртвые" source={dead} searchText={searchText} />

        <BasicSection title="NPC" source={npcs} searchText={searchText} />

        <BasicSection title="Прочее" source={misc} searchText={searchText} />
      </Window.Content>
    </Window>
  );
};
