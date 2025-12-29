function data = loadData(filename)
  data = csvread(filename, 1, 0); % başlık satırını atla
end
