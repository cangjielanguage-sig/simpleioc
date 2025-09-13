<div align="center">
<img alt="" src="doc/readme_image/SimpleIoc.png" width="20%" />
<h1> SimpleIoc </h1>
</div>


<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.53.13-brightgreen" style="display: inline-block;" />
</p>


## <img alt="" src="doc/readme_image/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 1 介绍

simpleioc是一款基于反射的依赖注入容器。IOC容器允许注册类型和创建实例，而不必直接在代码中创建对象实例，这有助于降低代码间的耦合度，提高代码的模块化和可测试性。

### 1.1 项目特性

1. simpleioc是一款基于反射的依赖注入容器。IOC容器允许注册类型和创建实例，而不必直接在代码中创建对象实例，这有助于降低代码间的耦合度，提高代码的模块化和可测试性。
2. 本项目迁移自[mvvmlight](https://github.com/lbugnion/mvvmlight)

### 1.2 分支说明

* `main` 分支适配仓颉v1.0.0。
* `1.0.0` 分支适配仓颉v1.0.0。
* `0.56.4` 分支适配仓颉v0.56.4。此分支不再维护。
* `0.53.18` 分支适配仓颉v0.53.18。
* `0.53.13` 分支适配仓颉v0.53.13。

## <img alt="" src="doc/readme_image/readme-icon-framework.png" style="display: inline-block;" width=3%/> 2 架构

### 2.1 项目结构

```shell
.
├── README.md
├── LICENSE
├── cjpm.toml
|
└── src
	└── test					# 测试代码
    	├── simpleIoc_test_auto_creation_test.cj
        ├── simpleIoc_test_contains_test.cj
        ├── simpleIoc_test_creation_time_test.cj
        ├── simpleIoc_test_exceptions_test.cj
        ├── simpleIoc_test_isRegistered_test.cj
        ├── simpleIoc_test_multiple_constructors_test.cj
        ├── simpleIoc_test_multiple_instances_test.cj
        ├── simpleioc_test_multiple_instances_test.cj.cj
        ├── simpleIoc_test_single_instance_test.cj
        ├── simpleIoc_test_unRegistration_test.cj
        ├── stubs.cj
    └── SimpleIoc.cj             # 核心代码
```

### 2.2 接口说明

| 名称  | 用途 | 
| --- | --- |
| `public static prop default: SimpleIoc{get(){_default}}`  | 获取单例 |
| `public func containsCreated<TClass>(): Bool`  | 检查注册表（_instancesRegistry）中是否包含特定类型 TClass 的实例  |
| `public func containsCreated<TClass>(key: String): Bool`  | 检查注册表（_instancesRegistry）中是否包含特定类型 TClass 且键值为key的实例  |
| `public func isRegistered<TClass>(): Bool`  | 检查映射表（_interfaceToClassMap）中是否包含特定类型 TClass 的映射 |
| `public func isRegistered<TClass>(key: String): Bool`  | 检查工厂表（_factories）中是否包含特定类型 TClass 且键值为key的工厂函数  |
| `public func registerDerived<TInterface, TClass>(createInstanceImmediately: Bool):Unit where TClass <: TInterface`  | 用与同时有接口和类的注册  |
| `public func registerDerived<TInterface, TClass>(factory: ConstructorInfo, createInstanceImmediately: Bool):Unit where TClass <: TInterface`  | 用与同时有接口和类 且有指定构造函数的注册  |
| `public func registerDerived<TInterface, TClass>(factory: ConstructorInfo, key: String, createInstanceImmediately: Bool):Unit where TClass <: TInterface`  | 用与同时有接口和类 且有指定构造函数和键值的注册  |
| `public func register<TClass>(createInstanceImmediately: Bool):Unit where TClass <: Object`  | 用于只有类的注册  |
| `public func register<TClass>(factory: ConstructorInfo, createInstanceImmediately: Bool):Unit where TClass <: Object`  | 用与只有类 且有指定构造函数的注册  |
| `public func register<TClass>(factory: ConstructorInfo, key: String, createInstanceImmediately: Bool):Unit where TClass <: Object`  | 用与只有类 且有指定构造函数和键值的注册  |
| `public func unregister<TClass>(): Unit`  | 用于从SimpleIoc容器中注销一个特定类型 TClass  |
| `public func unregister<TClass>(instance: TClass)`  | 用于从容器中移除特定的实例 instance  |
| `public func unregister<TClass>(key: String)`  | 用于从SimpleIoc容器中注销特定类型 TClass 和键的注册  |
| `public func reset()`  | 重置IOC容器 |
| `public func getAllCreatedInstances(serviceType: TypeInfo): ArrayList<Object>`  | 用于获取所有已创建的实例 |
| `public func getAllCreatedInstances<TService>():ArrayList<TService>`  | 用于获取指定类型 TService 的所有已创建实例 |
| `public func getAllInstances(serviceType: TypeInfo): ArrayList<Object>`  | 用于获取指定类型 serviceType 的所有实例 |
| `public func getAllInstances<TService>(): ArrayList<TService>`  | 用于获取所有 TService 类型的实例 |
| `public func getInstance(serviceType: TypeInfo): Object`  | 用于获取指定类型的实例。如果之前没有创建过实例，会创建一个新实例并缓存。 |
| ` public func getInstanceWithoutCaching(serviceType: TypeInfo): Object`  | 用于获取指定类型的新实例，但不会缓存。每次调用都会返回一个新的实例。 |
| `public func getInstance(serviceType: TypeInfo, key: String): Object`  |用于根据指定的类型和键获取实例。如果该键对应的实例不存在，会创建一个新实例并缓存。  |
| `public func getInstanceWithoutCaching(serviceType: TypeInfo, key: String): Object`  | 用于根据指定的类型和键获取新实例，但不会缓存。 |
| `public func getInstance<TService>(): TService`  | 用于获取指定泛型类型的实例。如果之前没有创建过实例，会创建一个新实例并缓存。 |
| `public func getInstanceWithoutCaching<TService>(): TService`  | 用于获取指定泛型类型的新实例，但不会缓存。 |
| `public func getInstance<TService>(key: String): TService`  | 用于根据指定的泛型类型和键获取实例。如果该键对应的实例不存在，会创建一个新实例并缓存。 |
| `public func getInstanceWithoutCaching<TService>(key: String): TService`  | 用于根据指定的泛型类型和键获取新实例，但不会缓存。 |

## <img alt="" src="doc/readme_image/readme-icon-compile.png" style="display: inline-block;" width=3%/> 3 使用说明

### 3.1 编译构建（Win/Linux/Mac）

```shell
cjpm update
cjpm build
```

### 3.2 功能示例
#### 3.2.0 示例用到的类

```cangjie
import std.random.*
import std.convert.*
import simpleioc.*

public interface ITestClass{}

public class TestBaseClass{
    public TestBaseClass(){}
    public func remove(){
        SimpleIoc.default.unregister(this)
    }
}

public class TestClass1 <: ITestClass{
    static var instancesCountNum:Int64 = 0
    public var identifier = { random:Random =>"${random.nextBits(32).format("x")}-${random.nextBits(16).format("x")}-${random.nextBits(16).format("x")}-${random.nextBits(16).format("x")}-${random.nextBits(48).format("x")}" }(Random())

    public TestClass1(){
        instancesCountNum++
    }
    static func reset(){
        instancesCountNum = 0
    }
    static func instancesCount(): Int64{
        return instancesCountNum
    }
}

public class TestClass5{
    public var _myProperty : ITestClass
    public var isMyPropertyNull = true

    public init(){
        MyProperty = TestClass1()
    }

	// 有多个构造函数时加上注解@Principal以声明主构函数
    @Principal
    public init(myProperty: ITestClass){
        _myProperty = myProperty
        isMyPropertyNull = false
    }
}
```

#### 3.2.1 接口与类同时注册，获取接口类型的实例

```cangjie
import simpleioc.*

main() {
    SimpleIoc.default.registerDerived<ITestClass, TestClass1>()
    var instance = SimpleIoc.default.getInstance<ITestClass>()
}
```
#### 3.2.2 指定构造函数，接口与类同时注册，获取接口类型的实例

```cangjie
import simpleioc.*

main() {
    var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
    var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
    SimpleIoc.default.registerDerived<ITestClass, TestClass1>(constructorInfo)
    var instance = SimpleIoc.default.getInstance<ITestClass>()
 }
```
#### 3.2.3 指定构造函数和键值，接口与类同时注册，获取接口类型的实例

```cangjie
import simpleioc.*

main() {
    let key1: String = "key1"
    var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
    var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
    SimpleIoc.default.registerDerived<ITestClass, TestClass1>(constructorInfo, key1)
    var instance = SimpleIoc.default.getInstance<ITestClass>(key1)
}
```
#### 3.2.4 类单独注册，获取类类型的实例

```cangjie
import simpleioc.*

main() {
    SimpleIoc.default.register<TestClass1>()
    SimpleIoc.default.getInstance<TestClass1>()
}
```
#### 3.2.5 指定构造函数，类单独注册，获取类类型的实例

```cangjie
import simpleioc.*

main() {
    var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
    var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
    SimpleIoc.default.register<TestClass1>(constructorInfo)
    SimpleIoc.default.getInstance<TestClass1>()
}
```
#### 3.2.6 指定构造函数和键值，类单独注册，获取类类型的实例
```cangjie
import simpleioc.*

main(){
    let key1: String = "key1"
    var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
    var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
    SimpleIoc.default.register<TestClass1>(constructorInfo, key1)
    var instance = SimpleIoc.default.getInstance<TestClass1>(key1)
}
```

#### 3.2.7 实际情况一般用法：自动依赖注入
```cangjie
import simpleioc.*

main() {
    SimpleIoc.default.registerDerived<ITestClass,TestClass1>()
    SimpleIoc.default.register<TestClass5>()
    var instance2 = SimpleIoc.default.getInstance<TestClass5>()
}
```

#### 3.2.8 注销特定类型
```cangjie
import simpleioc.*

main() {
    SimpleIoc.default.register<TestClass1>()
    SimpleIoc.default.unregister<TestClass1>()
}
```

#### 3.2.9 注销指定键值的特定类型
```cangjie
import simpleioc.*

main() {
    SimpleIoc.default.register<TestClass1>(key1)
    SimpleIoc.default.unregister<TestClass1>(key1);
}
```

#### 3.2.10 注销特定接口
```cangjie
import simpleioc.*

main() {
    SimpleIoc.default.registerDerived<ITestClass, TestClass1>()
    SimpleIoc.default.unregister<ITestClass>();
}
```

#### 3.2.11 注销指定实例
```cangjie
import simpleioc.*

main() {
    SimpleIoc.default.register<TestClass1>()
    var instance1 = SimpleIoc.default.getInstance<TestClass1>();
    SimpleIoc.default.unregister(instance1);
}
```

#### 3.2.12 获取所有注册的 TService 类型的实例
```cangjie
import simpleioc.*

main() {
    SimpleIoc.default.register<TestClass1>(true)
    var instances = SimpleIoc.default.getAllInstances<TestClass1>()
}
```

#### 3.2.13 判断特定类型是否注册以及判断实例是否创建
```cangjie
import simpleioc.*

main() {
    SimpleIoc.default.register<TestBaseClass>(true)
    SimpleIoc.default.isRegistered<TestBaseClass>()
    SimpleIoc.default.containsCreated<TestBaseClass>()
}
```

#### 3.2.14 重置IOC容器
```cangjie
import simpleioc.*

main(){
    SimpleIoc.default.reset()
}
```

## <img alt="" src="doc/readme_image/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 4 参与贡献

本项目由 [SIGCANGJIE / 仓颉兴趣组](https://gitcode.com/SIGCANGJIE) 实现并维护。技术支持和意见反馈请提Issue。

本项目是仓颉兴趣组 [一星级里程碑项目](https://gitcode.com/SIGCANGJIE/homepage/wiki/CompentencyModel.md)。

本项目基于 MIT License，欢迎给我们提交PR，欢迎参与任何形式的贡献。

本项目committer：[@leaveWhite9088](https://gitcode.com/leaveWhite9088)

This project is supervised by [@zhangyin-gitcode](https://gitcode.com/zhangyin_gitcode).
