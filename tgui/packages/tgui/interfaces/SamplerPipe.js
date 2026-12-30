import { useBackend } from '../backend';
import { NumberInput, Stack, Section, Input } from '../components';
import { Window } from '../layouts';

const GAS_NAMES = {
  phoron: 'Форон',
  oxygen: 'Кислород',
  nitrogen: 'Азот',
  carbon_dioxide: 'Углекислый газ',
  sleeping_agent: 'Закись азота',
  hydrogen: 'Водород',
  deuterium: 'Дейтерий',
  tritium: 'Тритий',
  helium: 'Гелий',
  watervapor: 'Водяной пар',
  fractol: 'Фрактол',
};

export const SamplerPipe = (props, context) => {
  const { act, data } = useBackend(context);
  const { gases, nodeName, locked } = data;
  return (
    <Window title="Атмосферное оповещение" width={320} height={400}>
      <Window.Content>
        <Section title={'Имя узла'}>
          <Input
            disabled={locked}
            fluid
            value={nodeName}
            onChange={(_, n) => act('setName', { name: n })}
          />
        </Section>
        <Section title={'Газы'}>
          {gases.map((gas) => (
            <Section key={gas.id} title={GAS_NAMES[gas.id] || gas.name}>
              <Stack>
                <Stack.Item grow>Нижний порог</Stack.Item>
                <Stack.Item>
                  <NumberInput
                    disabled={locked}
                    width={5}
                    minValue={0}
                    maxValue={1}
                    step={0.01}
                    value={gas.threshold.min}
                    onChange={(_, v) =>
                      act('setBound', { id: gas.id, bound: 'min', value: v })
                    }
                  />
                </Stack.Item>
              </Stack>
              <Stack>
                <Stack.Item grow>Верхний порог</Stack.Item>
                <Stack.Item>
                  <NumberInput
                    disabled={locked}
                    width={5}
                    minValue={0}
                    maxValue={1}
                    step={0.01}
                    value={gas.threshold.max}
                    onChange={(_, v) =>
                      act('setBound', { id: gas.id, bound: 'max', value: v })
                    }
                  />
                </Stack.Item>
              </Stack>
            </Section>
          ))}
        </Section>
      </Window.Content>
    </Window>
  );
};
