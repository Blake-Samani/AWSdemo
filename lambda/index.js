exports.handler = async () => {
  console.log("Hello from Terraform-managed Lambda");
  //logs to CloudWatch
  const timestamp = new Date().toISOString();
  console.log(`Current time: ${timestamp}`);

  return { statusCode: 200, body: JSON.stringify({ message: "Hello!", timestamp }) };
  // return 200 status code , standard response for successful HTTP requests
  // body contains a JSON string with a message and the current timestamp
};
