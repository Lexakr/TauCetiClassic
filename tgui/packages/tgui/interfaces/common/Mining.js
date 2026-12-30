import { pluralizeRussian } from 'common/string';
import { useBackend } from '../../backend';
import { Box, Button, NoticeBox } from '../../components';
import { formatMoney } from '../../format';

export const MiningUser = (props, context) => {
  const { act, data } = useBackend(context);
  const { insertIdText } = props;
  const { has_id, id } = data;
  return (
    <NoticeBox success={has_id}>
      {has_id ? (
        <>
          <Box
            display="inline-block"
            verticalAlign="middle"
            style={{
              float: 'left',
            }}>
            Авторизован: {id.name}.<br />У вас {formatMoney(id.points)}{' '}
            {pluralizeRussian(id.points, 'очко', 'очка', 'очков')}.
          </Box>
          <Button
            icon="eject"
            content="Извлечь ID"
            style={{
              float: 'right',
            }}
            onClick={() => act('logoff')}
          />
          <Box
            style={{
              clear: 'both',
            }}
          />
        </>
      ) : (
        insertIdText
      )}
    </NoticeBox>
  );
};
