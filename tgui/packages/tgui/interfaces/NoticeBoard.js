import { useBackend } from '../backend';
import { Box, Button, Flex, Section } from '../components';
import { Window } from '../layouts';

export const NoticeBoard = (props, context) => {
  const { act, data } = useBackend(context);
  const { notices = {} } = data;

  return (
    <Window width={425} height={176}>
      <Window.Content backgroundColor="#704D25">
        {!notices.length ? (
          <Section>
            <Box color="white" align="center">
              Доска объявлений пуста!
            </Box>
          </Section>
        ) : (
          notices.map((notice) => (
            <Flex
              key={notice.ref}
              color="black"
              backgroundColor="white"
              style={{ padding: '2px 2px 0 2px' }}
              mb={0.5}>
              <Flex.Item align="center" grow={1}>
                <Box align="center">{notice.name}</Box>
              </Flex.Item>
              <Flex.Item>
                {(notice.isphoto && (
                  <Button
                    icon="image"
                    content="Посмотреть"
                    onClick={() => act('look', { ref: notice.ref })}
                  />
                )) ||
                  (notice.ispaper && (
                    <>
                      <Button
                        icon="eye"
                        tooltip="Прочитать"
                        onClick={() => act('read', { ref: notice.ref })}
                      />
                      <Button
                        icon="pen"
                        tooltip="Написать"
                        onClick={() => act('write', { ref: notice.ref })}
                      />
                    </>
                  )) ||
                  'Неизвестный объект'}
                <Button
                  icon="eject"
                  tooltip="Снять"
                  onClick={() => act('remove', { ref: notice.ref })}
                />
              </Flex.Item>
            </Flex>
          ))
        )}
      </Window.Content>
    </Window>
  );
};
