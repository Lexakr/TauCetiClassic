import { useBackend } from '../backend';
import { Button, LabeledList, Section } from '../components';
import { Window } from '../layouts';

export const TransferValve = (props, context) => {
  const { act, data } = useBackend(context);
  const { attachmentOne, attachmentTwo, valveAttachment, valveOpen } = data;
  return (
    <Window width={400} height={180}>
      <Window.Content>
        <Section
          title="Клапан"
          buttons={
            <Button
              icon={valveOpen ? 'toggle-on' : 'toggle-off'}
              content={valveOpen ? 'Открыт' : 'Закрыт'}
              tooltip={valveOpen ? 'Закрыть клапан' : 'Открыть клапан'}
              disabled={!attachmentOne || !attachmentTwo}
              selected={valveOpen}
              onClick={() => act('open')}
            />
          }>
          <LabeledList>
            <LabeledList.Item label="Левый баллон">
              <Button
                content={!attachmentTwo ? 'Отсутствует' : attachmentTwo}
                tooltip={!attachmentTwo ? 'Присоединить' : 'Отсоединить'}
                onClick={() => act('leftTank')}
              />
            </LabeledList.Item>
            <LabeledList.Item label="Устройство клапана">
              <Button
                content={!valveAttachment ? 'Отсутствует' : valveAttachment}
                tooltip={!valveAttachment ? 'Присоединить' : 'Отсоединить'}
                onClick={() => act('device')}
              />
              {!!valveAttachment && (
                <Button
                  tooltip="Настроить"
                  icon="gear"
                  onClick={() => act('viewDevice')}
                />
              )}
            </LabeledList.Item>
            <LabeledList.Item label="Правый баллон">
              <Button
                content={!attachmentOne ? 'Отсутствует' : attachmentOne}
                tooltip={!attachmentOne ? 'Присоединить' : 'Отсоединить'}
                onClick={() => act('rightTank')}
              />
            </LabeledList.Item>
          </LabeledList>
        </Section>
      </Window.Content>
    </Window>
  );
};
