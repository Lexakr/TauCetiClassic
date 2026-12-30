import { useBackend } from '../backend';
import {
  Button,
  LabeledList,
  NumberInput,
  ProgressBar,
  Section,
} from '../components';
import { Window } from '../layouts';

export const Tank = (props, context) => {
  const { act, data } = useBackend(context);
  return (
    <Window width={400} height={120}>
      <Window.Content>
        <Section>
          <LabeledList>
            <LabeledList.Item label="Давление">
              <ProgressBar
                value={data.tankPressure / 1013}
                ranges={{
                  good: [0.35, Infinity],
                  average: [0.15, 0.35],
                  bad: [-Infinity, 0.15],
                }}>
                {data.tankPressure + ' кПа'}
              </ProgressBar>
            </LabeledList.Item>
            <LabeledList.Item label="Регулятор давления">
              <Button
                icon="fast-backward"
                tooltip="Минимум"
                disabled={data.ReleasePressure === data.minReleasePressure}
                onClick={() =>
                  act('pressure', {
                    pressure: 'min',
                  })
                }
              />
              <NumberInput
                animated
                value={parseFloat(data.releasePressure)}
                width="68px"
                unit="кПа"
                minValue={data.minReleasePressure}
                maxValue={data.maxReleasePressure}
                onChange={(e, value) =>
                  act('pressure', {
                    pressure: value,
                  })
                }
              />
              <Button
                icon="fast-forward"
                tooltip="Максимум"
                disabled={data.ReleasePressure === data.maxReleasePressure}
                onClick={() =>
                  act('pressure', {
                    pressure: 'max',
                  })
                }
              />
              <Button
                icon="undo"
                content=""
                tooltip="Сбросить"
                disabled={data.ReleasePressure === data.defaultReleasePressure}
                onClick={() =>
                  act('pressure', {
                    pressure: 'reset',
                  })
                }
              />
              <Button
                icon={data.connected ? 'toggle-on' : 'toggle-off'}
                content=""
                tooltip={
                  data.connected
                    ? 'Отключить подачу в маску'
                    : 'Включить подачу в маску'
                }
                selected={data.connected ? 'selected' : null}
                onClick={() => act('internal')}
              />
            </LabeledList.Item>
          </LabeledList>
        </Section>
      </Window.Content>
    </Window>
  );
};
