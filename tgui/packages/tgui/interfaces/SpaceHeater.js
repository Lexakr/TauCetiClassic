import { useBackend } from '../backend';
import {
  AnimatedNumber,
  Button,
  Knob,
  LabeledControls,
  LabeledList,
  ProgressBar,
  Section,
} from '../components';
import { Window } from '../layouts';

const MODE_LABELS = {
  Auto: 'Авто',
  Heat: 'Нагрев',
  Cool: 'Охлаждение',
  Standby: 'Ожидание',
};

export const SpaceHeater = (props, context) => {
  const { act, data } = useBackend(context);
  const {
    open,
    on,
    mode,
    hasPowercell,
    powercellName,
    powerLevel,
    targetTemp,
    minTemp,
    maxTemp,
    currentTemp,
  } = data;
  return (
    <Window width={450} height={280}>
      <Window.Content>
        <Section
          title="Питание"
          buttons={
            <Button
              icon={on ? 'power-off' : 'times'}
              content={on ? 'Вкл.' : 'Выкл.'}
              selected={on}
              onClick={() => act('power')}
            />
          }>
          <LabeledList>
            {!!open && (
              <LabeledList.Item label="Аккумулятор">
                <Button
                  content={powercellName ? powercellName : '-----'}
                  tooltip={
                    hasPowercell
                      ? 'Извлечь аккумулятор'
                      : 'Вставить аккумулятор'
                  }
                  onClick={() => act('operateCell')}
                />
              </LabeledList.Item>
            )}
            <LabeledList.Item label="Запас энергии">
              <ProgressBar
                ranges={{
                  good: [50, Infinity],
                  average: [25, 50],
                  bad: [-Infinity, 25],
                }}
                minValue={0}
                maxValue={100}
                value={powerLevel}
              />
            </LabeledList.Item>
          </LabeledList>
        </Section>
        <Section title="Термостат">
          <LabeledControls>
            <LabeledControls.Item label="Текущая температура">
              {currentTemp === 'N/A' ? (
                'Н/Д'
              ) : (
                <>
                  <AnimatedNumber value={currentTemp} />℃
                </>
              )}
            </LabeledControls.Item>
            <LabeledControls.Item label="Целевая температура">
              <Knob
                size={2}
                value={targetTemp}
                unit={'℃'}
                minValue={minTemp}
                maxValue={maxTemp}
                onChange={(e, value) =>
                  act('setTemp', {
                    temperature: value,
                  })
                }
              />
              {targetTemp === 'N/A' ? (
                'Н/Д'
              ) : (
                <>
                  <AnimatedNumber value={targetTemp} />℃
                </>
              )}
            </LabeledControls.Item>
            <LabeledControls.Item label="Режим работы">
              <Button
                content={MODE_LABELS[mode] || mode}
                onClick={() => act('mode')}
              />
            </LabeledControls.Item>
          </LabeledControls>
        </Section>
      </Window.Content>
    </Window>
  );
};
