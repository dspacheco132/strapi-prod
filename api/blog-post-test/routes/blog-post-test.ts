export default {
  routes: [
    {
      method: 'GET',
      path: '/blog-post-tests',
      handler: 'blog-post-test.find',
    },
    {
      method: 'GET',
      path: '/blog-post-tests/:id',
      handler: 'blog-post-test.findOne',
    },
    {
      method: 'POST',
      path: '/blog-post-tests',
      handler: 'blog-post-test.create',
    },
    {
      method: 'PUT',
      path: '/blog-post-tests/:id',
      handler: 'blog-post-test.update',
    },
    {
      method: 'DELETE',
      path: '/blog-post-tests/:id',
      handler: 'blog-post-test.delete',
    },
  ],
};