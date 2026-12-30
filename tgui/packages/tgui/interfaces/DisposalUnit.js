import { useBackend } from '../backend';
import { Button, LabeledList, Section, Box, ProgressBar } from '../components';
import { Window } from '../layouts';

export const DisposalUnit = (props, context) => {
  const { act, data } = useBackend(context);
  let stateColor;
  let stateText;
  if (data.mode === 2) {
    stateColor = 'good';
    stateText = 'Готов';
  } else if (data.mode === 0) {
    stateColor = 'bad';
    stateText = 'Выключен';
  } else if (data.mode < 0) {
    stateColor = 'bad';
    stateText = 'Обесточен';
  } else if (data.mode === 1) {
    stateColor = 'average';
    stateText = 'Накачка давления';
  } else {
    stateColor = 'average';
    stateText = 'Ожидание';
  }
  return (
    <Window width={340} height={185}>
      <Window.Content>
        <Section>
          <LabeledList>
            <LabeledList.Item label="Состояние" color={stateColor}>
              {stateText}
            </LabeledList.Item>
            <LabeledList.Item label="Давление">
              <ProgressBar
                ranges={{
                  bad: [-Infinity, 0],
                  average: [0, 99],
                  good: [99, Infinity],
                }}
                value={data.pressure}
                minValue={0}
                maxValue={100}
              />
            </LabeledList.Item>
            <LabeledList.Item label="Рычаг смыва">
              <Button
                icon="toggle-off"
                disabled={data.isAI || data.panel_open}
                content="Сброшен"
                selected={data.flushing ? null : 'selected'}
                onClick={() => act('handle-0')}
              />
              <Button
                icon="toggle-on"
                disabled={data.isAI || data.panel_open}
                content="Взведён"
                selected={data.flushing ? 'selected' : null}
                onClick={() => act('handle-1')}
              />
            </LabeledList.Item>
            <LabeledList.Item label="Питание">
              <Button
                icon="toggle-off"
                disabled={data.mode === -1}
                content="Выкл."
                selected={data.mode ? null : 'selected'}
                onClick={() => act('pump-0')}
              />
              <Button
                icon="toggle-on"
                disabled={data.mode === -1}
                content="Вкл."
                selected={data.mode ? 'selected' : null}
                onClick={() => act('pump-1')}
              />
            </LabeledList.Item>
            <LabeledList.Item label="Выброс">
              <Button
                icon="sign-out-alt"
                disabled={data.isAI}
                content="Выбросить содержимое"
                onClick={() => act('eject')}
              />
            </LabeledList.Item>
          </LabeledList>
        </Section>
      </Window.Content>
    </Window>
  );
};
