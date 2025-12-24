export default {
  routes: [
    {
      method: 'GET',
      path: '/category-tests',
      handler: 'category-test.find',
    },
    {
      method: 'GET',
      path: '/category-tests/:id',
      handler: 'category-test.findOne',
    },
    {
      method: 'POST',
      path: '/category-tests',
      handler: 'category-test.create',
    },
    {
      method: 'PUT',
      path: '/category-tests/:id',
      handler: 'category-test.update',
    },
    {
      method: 'DELETE',
      path: '/category-tests/:id',
      handler: 'category-test.delete',
    },
  ],
};