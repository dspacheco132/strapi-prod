export default {
  routes: [
    {
      method: 'GET',
      path: '/case-study-tests',
      handler: 'case-study-test.find',
    },
    {
      method: 'GET',
      path: '/case-study-tests/:id',
      handler: 'case-study-test.findOne',
    },
    {
      method: 'POST',
      path: '/case-study-tests',
      handler: 'case-study-test.create',
    },
    {
      method: 'PUT',
      path: '/case-study-tests/:id',
      handler: 'case-study-test.update',
    },
    {
      method: 'DELETE',
      path: '/case-study-tests/:id',
      handler: 'case-study-test.delete',
    },
  ],
};