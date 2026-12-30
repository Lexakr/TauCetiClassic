import { useBackend } from '../backend';
import { Button, Input, LabeledList, Section, NoticeBox } from '../components';
import { Window } from '../layouts';
import { AccessList } from './common/AccessList';

type Data = {
  oneAccess: number | boolean | null | undefined;
  unres_direction: number;
  passedName: string;
  lastOperator: string;
  regions: string[];
  accesses: string[];
};

const OPERATOR_LABELS: Record<string, string> = {
  None: 'нет',
  Unknown: 'неизвестно',
};

export const AirLockMainSection = (props, context) => {
  const { act, data } = useBackend<Data>(context);
  const {
    accesses = [],
    oneAccess,
    passedName,
    regions = [],
    unres_direction,
    lastOperator,
  } = data;

  const operatorDisplay = lastOperator
    ? OPERATOR_LABELS[lastOperator] || lastOperator
    : 'нет';

  return (
    <Section title="Основное">
      <NoticeBox info>Последний оператор: {operatorDisplay}.</NoticeBox>
      <LabeledList>
        <LabeledList.Item label="Требуемый доступ">
          <Button
            icon={oneAccess ? 'unlock' : 'lock'}
            content={oneAccess ? 'Один из выбранных' : 'Все выбранные'}
            onClick={() => act('one_access')}
          />
        </LabeledList.Item>
        <LabeledList.Item label="Свободный проход">
          <Button
            icon={unres_direction & 1 ? 'check-square-o' : 'square-o'}
            content="Север"
            selected={unres_direction & 1}
            onClick={() =>
              act('direc_set', {
                unres_direction: '1',
              })
            }
          />
          <Button
            icon={unres_direction & 2 ? 'check-square-o' : 'square-o'}
            content="Юг"
            selected={unres_direction & 2}
            onClick={() =>
              act('direc_set', {
                unres_direction: '2',
              })
            }
          />
          <Button
            icon={unres_direction & 4 ? 'check-square-o' : 'square-o'}
            content="Восток"
            selected={unres_direction & 4}
            onClick={() =>
              act('direc_set', {
                unres_direction: '4',
              })
            }
          />
          <Button
            icon={unres_direction & 8 ? 'check-square-o' : 'square-o'}
            content="Запад"
            selected={unres_direction & 8}
            onClick={() =>
              act('direc_set', {
                unres_direction: '8',
              })
            }
          />
        </LabeledList.Item>
        <LabeledList.Item label="Название шлюза">
          <Input
            fluid
            maxLength={30}
            value={passedName}
            onChange={(e, value) =>
              act('passedName', {
                passedName: value,
              })
            }
          />
        </LabeledList.Item>
      </LabeledList>
      <AccessList
        accesses={data.regions}
        selectedList={data.accesses}
        accessMod={(ref) =>
          act('set', {
            access: ref,
          })
        }
        grantAll={() => act('grant_all')}
        denyAll={() => act('clear_all')}
        grantDep={(ref) =>
          act('grant_region', {
            region: ref,
          })
        }
        denyDep={(ref) =>
          act('deny_region', {
            region: ref,
          })
        }
      />
    </Section>
  );
};

export const AirlockElectronics = (props, context) => {
  return (
    <Window width={460} height={560}>
      <Window.Content scrollable>
        <AirLockMainSection />
      </Window.Content>
    </Window>
  );
};
