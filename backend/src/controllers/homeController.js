const getHome = (req, res) => {
  res.status(200).json({
    message: "Welcome to Kharcha Splitter API",
  });
};

module.exports = { getHome };