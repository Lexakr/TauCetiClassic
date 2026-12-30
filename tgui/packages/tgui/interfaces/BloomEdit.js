import { useBackend } from '../backend';

import { LabeledList, Section, Box, Button, NumberInput } from '../components';

import { Window } from '../layouts';

export const BloomEdit = (props, context) => {
  const { act, data } = useBackend(context);

  const {
    glow_brightness_base,
    glow_brightness_power,
    glow_contrast_base,
    glow_contrast_power,
    exposure_brightness_base,
    exposure_brightness_power,
    exposure_contrast_base,
    exposure_contrast_power,
  } = data;

  return (
    <Window title="Настройка свечения" width={580} height={500}>
      <Window.Content>
        <Section title="Параметры свечения (Bloom)">
          <LabeledList>
            <LabeledList.Item label="Базовая яркость лампы">
              <Box inline>Базовая яркость лампы, независимо от силы света</Box>
              <NumberInput
                fluid
                value={glow_brightness_base}
                minValue={-10}
                maxValue={10}
                step={0.01}
                width="20px"
                onChange={(e, value) =>
                  act('glow_brightness_base', {
                    value: value,
                  })
                }
              />
            </LabeledList.Item>
            <LabeledList.Item label="Множитель яркости лампы">
              <Box inline>Яркость лампы на единицу силы света</Box>
              <NumberInput
                fluid
                value={glow_brightness_power}
                minValue={-10}
                maxValue={10}
                step={0.01}
                width="20px"
                onChange={(e, value) =>
                  act('glow_brightness_power', {
                    value: value,
                  })
                }
              />
            </LabeledList.Item>
            <LabeledList.Item label="Базовый контраст лампы">
              <Box inline>Базовый контраст лампы, независимо от силы света</Box>
              <NumberInput
                fluid
                value={glow_contrast_base}
                minValue={-10}
                maxValue={10}
                step={0.01}
                width="20px"
                onChange={(e, value) =>
                  act('glow_contrast_base', {
                    value: value,
                  })
                }
              />
            </LabeledList.Item>
            <LabeledList.Item label="Множитель контраста лампы">
              <Box inline>Контраст лампы на единицу силы света</Box>
              <NumberInput
                fluid
                value={glow_contrast_power}
                minValue={-10}
                maxValue={10}
                step={0.01}
                width="20px"
                onChange={(e, value) =>
                  act('glow_contrast_power', {
                    value: value,
                  })
                }
              />
            </LabeledList.Item>
            <LabeledList.Item label="Базовая яркость конуса">
              <Box inline>Базовая яркость свечения конуса</Box>
              <NumberInput
                fluid
                value={exposure_brightness_base}
                minValue={-10}
                maxValue={10}
                step={0.01}
                width="20px"
                onChange={(e, value) =>
                  act('exposure_brightness_base', {
                    value: value,
                  })
                }
              />
            </LabeledList.Item>
            <LabeledList.Item label="Множитель яркости конуса">
              <Box inline>Яркость свечения конуса на единицу силы света</Box>
              <NumberInput
                fluid
                value={exposure_brightness_power}
                minValue={-10}
                maxValue={10}
                step={0.01}
                width="20px"
                onChange={(e, value) =>
                  act('exposure_brightness_power', {
                    value: value,
                  })
                }
              />
            </LabeledList.Item>
            <LabeledList.Item label="Базовый контраст конуса">
              <Box inline>Базовый контраст свечения конуса</Box>
              <NumberInput
                fluid
                value={exposure_contrast_base}
                minValue={-10}
                maxValue={10}
                step={0.01}
                width="20px"
                onChange={(e, value) =>
                  act('exposure_contrast_base', {
                    value: value,
                  })
                }
              />
            </LabeledList.Item>
            <LabeledList.Item label="Множитель контраста конуса">
              <Box inline>Контраст свечения конуса на единицу силы света</Box>
              <NumberInput
                fluid
                value={exposure_contrast_power}
                minValue={-10}
                maxValue={10}
                step={0.01}
                width="20px"
                onChange={(e, value) =>
                  act('exposure_contrast_power', {
                    value: value,
                  })
                }
              />
            </LabeledList.Item>
            <LabeledList.Divider />
            <LabeledList.Item>
              <Button
                content="Перезагрузить лампы с новыми параметрами"
                onClick={() => act('update_lamps')}
              />
              <Button
                content="Сбросить по умолчанию"
                onClick={() => act('default')}
              />
            </LabeledList.Item>
          </LabeledList>
        </Section>
      </Window.Content>
    </Window>
  );
};
