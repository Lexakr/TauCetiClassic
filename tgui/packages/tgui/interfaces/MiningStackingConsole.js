import { toTitleCase } from 'common/string';
import { useBackend } from '../backend';
import {
  Button,
  Section,
  LabeledList,
  AnimatedNumber,
  NumberInput,
} from '../components';
import { Window } from '../layouts';

const STACK_TYPE_LABELS = {
  glass: 'Стекло',
  metal: 'Металл',
  plasteel: 'Пласталь',
  'phoron glass': 'Фороновое стекло',
  iron: 'Железо',
  'sandstone brick': 'Песчаник',
  diamond: 'Алмаз',
  uranium: 'Уран',
  'solid phoron': 'Твёрдый форон',
  plastic: 'Пластик',
  'plastic sheets': 'Пластиковые листы',
  gold: 'Золото',
  silver: 'Серебро',
  bananium: 'Бананиум',
  'enriched uranium': 'Обогащённый уран',
  platinum: 'Платина',
  'metallic hydrogen': 'Металлический водород',
  tritium: 'Тритий',
  osmium: 'Осмий',
  deuterium: 'Дейтерий',
};

const getStackLabel = (type) => STACK_TYPE_LABELS[type] || toTitleCase(type);

export const MiningStackingConsole = (props, context) => {
  const { act, data } = useBackend(context);

  const { stacktypes, stackingAmt } = data;

  return (
    <Window width={400} height={500}>
      <Window.Content>
        <Section title="Управление укладчиком">
          <LabeledList>
            <LabeledList.Item label="Размер стопки">
              <NumberInput
                fluid
                value={stackingAmt}
                minValue={1}
                maxValue={50}
                stepPixelSize={5}
                onChange={(e, val) => act('change_stack', { amt: val })}
              />
            </LabeledList.Item>
            <LabeledList.Divider />
            {(stacktypes.length &&
              stacktypes.sort().map((stack) => (
                <LabeledList.Item
                  key={stack.type}
                  label={getStackLabel(stack.type)}
                  buttons={
                    <Button
                      icon="eject"
                      onClick={() =>
                        act('release_stack', { stack: stack.type })
                      }>
                      Выдать
                    </Button>
                  }>
                  <AnimatedNumber value={stack.amt} />
                </LabeledList.Item>
              ))) || (
              <LabeledList.Item label="Пусто" color="average">
                В машине нет стопок.
              </LabeledList.Item>
            )}
          </LabeledList>
        </Section>
      </Window.Content>
    </Window>
  );
};
