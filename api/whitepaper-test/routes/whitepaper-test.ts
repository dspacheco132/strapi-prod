export default {
  routes: [
    {
      method: 'GET',
      path: '/whitepaper-tests',
      handler: 'whitepaper-test.find',
    },
    {
      method: 'GET',
      path: '/whitepaper-tests/:id',
      handler: 'whitepaper-test.findOne',
    },
    {
      method: 'POST',
      path: '/whitepaper-tests',
      handler: 'whitepaper-test.create',
    },
    {
      method: 'PUT',
      path: '/whitepaper-tests/:id',
      handler: 'whitepaper-test.update',
    },
    {
      method: 'DELETE',
      path: '/whitepaper-tests/:id',
      handler: 'whitepaper-test.delete',
    },
  ],
};