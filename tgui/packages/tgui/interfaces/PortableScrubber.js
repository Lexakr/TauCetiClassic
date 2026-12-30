import { useBackend } from '../backend';
import { Button, LabeledList, NumberInput, Section } from '../components';
import { Window } from '../layouts';
import { PortableBasicInfo } from './common/PortableAtmos';

export const PortableScrubber = (props, context) => {
  const { act, data } = useBackend(context);
  const filter_types = data.filter_types || [];
  const { target_rate, default_rate, min_rate, max_rate } = data;
  return (
    <Window width={330} height={410}>
      <Window.Content>
        <PortableBasicInfo />
        <Section title="Скруббер">
          <LabeledList>
            <LabeledList.Item label="Расход газа">
              <NumberInput
                value={target_rate}
                unit="л/с"
                width="75px"
                minValue={min_rate}
                maxValue={max_rate}
                step={10}
                onChange={(e, value) =>
                  act('rate', {
                    rate: value,
                  })
                }
              />
            </LabeledList.Item>
            <LabeledList.Item label="Пресеты">
              <Button
                icon="minus"
                tooltip="Минимум"
                disabled={target_rate === min_rate}
                onClick={() =>
                  act('rate', {
                    rate: 'min',
                  })
                }
              />
              <Button
                icon="sync"
                tooltip="Сбросить"
                disabled={target_rate === default_rate}
                onClick={() =>
                  act('rate', {
                    rate: 'reset',
                  })
                }
              />
              <Button
                icon="plus"
                tooltip="Максимум"
                disabled={target_rate === max_rate}
                onClick={() =>
                  act('rate', {
                    rate: 'max',
                  })
                }
              />
            </LabeledList.Item>
          </LabeledList>
        </Section>
      </Window.Content>
    </Window>
  );
};
