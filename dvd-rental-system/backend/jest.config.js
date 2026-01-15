module.exports = {
  testEnvironment: 'node',
  testMatch: ['**/*.test.js'],
  collectCoverageFrom: ['index.js'],
  testTimeout: 10000,
  forceExit: true,
  detectOpenHandles: true,
  verbose: true
};
