#!/bin/bash
# # ros2 humble version ubuntu 22.04
# # 安装 cmake
 sudo tar -zxvf  cmake-3.15.0-Linux-x86_64.tar.gz
 sudo mv cmake-3.15.0-Linux-x86_64/ /opt/cmake-3.15.0
 sudo ln -sf /opt/cmake-3.15.0/bin/* /usr/bin/
 sudo rm -rf cmake-3.15.0-Linux-x86_64.tar.gz


# 安装 eigen
sudo unzip -q  eigen-3.4.0.zip
cd eigen-3.4.0 && mkdir build && cd build
cmake ..
make -j8
sudo make install
cd ..
cp -r Eigen /usr/local/include
cd ..

# 安装 geographiclib-r2.0
sudo unzip -q  geographiclib-r2.0.zip
cd geographiclib-r2.0 && mkdir build && cd build
cmake ..
make -j8
sudo make install
cd ../..

# 安装 Sophus
sudo tar -zxvf  Sophus_22.04.1.tar.gz
cd Sophus && mkdir build && cd build
cmake ..
make -j8
sudo make install
cd ../..

# 安装 ceres
sudo tar -zxvf    ceres-solver-2.0.0.tar.gz
cd ceres-solver && mkdir ceres-bin && cd ceres-bin
cmake -G Ninja ..
ninja -j4
sudo ninja install
cd ../..

# 安装 g2o
# sudo tar -zxvf    g2o.tar.gz
# cd g2o && mkdir build && cd build
# cmake ..
# make -j8
# sudo make install
# sudo rm -rf g2o-20201223_git.tar.gz
# cd ../..

# 安装 tini
# sudo dpkg -i  tini.deb
sudo apt-get clean

# 更新动态链接库缓存
sudo ldconfig

# cmake --version
# ls /usr/include/eigen3/Eigen
# protoc --version
# ls /usr/local/lib/libGeographic*
# ls /usr/local/include/sophus
# ls /usr/local/lib/libceres*
# ls /usr/local/lib/libg2o*


