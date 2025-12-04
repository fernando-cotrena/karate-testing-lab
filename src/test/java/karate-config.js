function fn() {
    karate.configure('logPrettyRequest', true);
    karate.configure('logPrettyResponse', true);
    karate.configure('printEnabled', true);
  
    var env = karate.env || 'local';
  
    if (env == 'local') {
      karate.log('Running in LOCAL environment');
      return { baseUrl: 'http://localhost:8080' };
    }
  
    if (env == 'dev') {
      karate.log('Running in DEV environment');
      return { baseUrl: 'https://dev.api.com' };
    }
  
    return {};
  }
  