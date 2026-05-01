function fn() {

  var env = karate.env || 'test';

  karate.log('Environment selected:', env);

  var config = { env: env };

  if (env == 'test') {

    config.baseUrl = 'https://test-api.example.com';

  } else if (env == 'qa') {

    config.baseUrl = 'https://petstore.swagger.io/v2';

  } else if (env == 'prod') {

    config.baseUrl = 'https://api.example.com';

  } else {

    karate.fail('Invalid environment: ' + env);

  }

  karate.log('Base URL:', config.baseUrl);

  return config;
}