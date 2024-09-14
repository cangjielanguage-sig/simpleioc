package simpleioc.test

import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*
import std.reflect.*
import simpleioc.*

@Test
class SimpleIocTestAutoCreationTest {
    // 12个
    @TestCase
    public func testAutoCreationWithdefaultClass() {
        // OK
        SimpleIoc.default.reset()
        SimpleIoc.default.register<TestClass1>(true)

        var instances: ArrayList<TestClass1> = SimpleIoc.default.getAllInstances<TestClass1>()
        @Expect(instances.size, 1)

        var defaultInstance: TestClass1 = SimpleIoc.default.getInstance<TestClass1>()
        var firstinstance: TestClass1 = instances.toArray()[0]
        @Expect(refEq(defaultInstance, firstinstance))
    }

    @TestCase
    public func testAutoCreationWithFactory() {
        // OK
        SimpleIoc.default.reset()

        var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.register<TestClass1>(constructorInfo, true)

        var instances = SimpleIoc.default.getAllInstances<TestClass1>()
        @Expect(instances.size, 1)

        var defaultInstance: TestClass1 = SimpleIoc.default.getInstance<TestClass1>()
        var firstinstance: TestClass1 = instances.toArray()[0]
        @Expect(refEq(defaultInstance, firstinstance))
    }

    @TestCase
    public func testAutoCreationWithFactoryAndKey() {
        // OK
        SimpleIoc.default.reset()

        let key1: String = "key1"
        var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.register<TestClass1>(constructorInfo, key1, true)

        var instances = SimpleIoc.default.getAllInstances<TestClass1>()
        @Expect(instances.size, 1)

        var defaultInstance: TestClass1 = SimpleIoc.default.getInstance<TestClass1>(key1)
        var firstinstance: TestClass1 = instances.toArray()[0]
        @Expect(refEq(defaultInstance, firstinstance))
    }

    @TestCase
    public func testAutoCreationWithFactoryForInterface() {
        SimpleIoc.default.reset()

        var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.registerDerived<ITestClass, TestClass1>(constructorInfo, true)

        var instances = SimpleIoc.default.getAllInstances<ITestClass>()
        @Expect(instances.size, 1)

        var defaultInstance = SimpleIoc.default.getInstance<ITestClass>()
        var firstinstance = instances.toArray()[0]
        @Expect(refEq((defaultInstance as Object).getOrThrow(), (firstinstance as Object).getOrThrow()))
    }

    @TestCase
    public func testAutoCreationWithFactoryForInterfaceAndKey() {
        SimpleIoc.default.reset()
        let key1: String = "key1"

        var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.registerDerived<ITestClass, TestClass1>(constructorInfo, key1, true)

        var instances = SimpleIoc.default.getAllInstances<ITestClass>()
        @Expect(instances.size, 1)

        var defaultInstance = SimpleIoc.default.getInstance<ITestClass>(key1)
        var firstinstance = instances.toArray()[0]
        @Expect(refEq((defaultInstance as Object).getOrThrow(), (firstinstance as Object).getOrThrow()))
    }

    @TestCase
    public func testAutoCreationWithInterface() {
        // OK
        SimpleIoc.default.reset()
        SimpleIoc.default.registerDerived<ITestClass, TestClass1>(true)

        var instances = SimpleIoc.default.getAllInstances<ITestClass>()
        @Expect(instances.size, 1)

        var defaultInstance: ITestClass = SimpleIoc.default.getInstance<ITestClass>()
        var firstinstance: ITestClass = instances.toArray()[0]
        @Expect(refEq((defaultInstance as Object).getOrThrow(), (firstinstance as Object).getOrThrow()))
    }

    @TestCase
    public func testDelayedCreationWithdefaultClass() {
        // OK
        SimpleIoc.default.reset()
        TestClass1.reset()

        SimpleIoc.default.register<TestClass1>()
        @Expect(TestClass1.instancesCount(), 0)

        SimpleIoc.default.getInstance<TestClass1>()
        @Expect(TestClass1.instancesCount(), 1)

        var instances = SimpleIoc.default.getAllInstances<TestClass1>()
        var instance = SimpleIoc.default.getInstance<TestClass1>()
        var firstinstance: TestClass1 = instances.toArray()[0]
        @Expect(refEq(instance, firstinstance))
    }

    @TestCase
    public func testDelayedCreationWithFactory() {
        // OK
        SimpleIoc.default.reset()
        TestClass1.reset()

        var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.register<TestClass1>(constructorInfo)
        @Expect(TestClass1.instancesCount(), 0)

        SimpleIoc.default.getInstance<TestClass1>()
        @Expect(TestClass1.instancesCount(),1)

        var instances = SimpleIoc.default.getAllInstances<TestClass1>()
        var instance = SimpleIoc.default.getInstance<TestClass1>()
        var firstinstance: TestClass1 = instances.toArray()[0]
        @Expect(refEq(instance, firstinstance))
    }

    @TestCase
    public func testDelayedCreationWithFactoryAndKey() {
        // OK
        SimpleIoc.default.reset()
        TestClass1.reset()

        let key1: String = "key1"
        var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.register<TestClass1>(constructorInfo, key1)
        @Expect(TestClass1.instancesCount(),0)

        var instance = SimpleIoc.default.getInstance<TestClass1>(key1)
        @Expect(TestClass1.instancesCount(),1)

        var instances = SimpleIoc.default.getAllInstances<TestClass1>()
        var firstinstance: TestClass1 = instances.toArray()[0]
        @Expect(refEq(instance, firstinstance))
    }

    @TestCase
    public func testDelayedCreationWithFactoryForInterface() {
        SimpleIoc.default.reset()
        TestClass1.reset()

        var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.registerDerived<ITestClass, TestClass1>(constructorInfo)
        @Expect(TestClass1.instancesCount(),0)

        var instance = SimpleIoc.default.getInstance<ITestClass>()
        @Expect(TestClass1.instancesCount(),1)

        var instances = SimpleIoc.default.getAllInstances<ITestClass>()
        var firstinstance = instances.toArray()[0]
        @Expect(refEq((instance as Object).getOrThrow(), (firstinstance as Object).getOrThrow()))
    }

    @TestCase
    public func testDelayedCreationWithFactoryForInterfaceAndKey() {
        SimpleIoc.default.reset()
        TestClass1.reset()
        let key1: String = "key1"

        var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.registerDerived<ITestClass, TestClass1>(constructorInfo, key1)
        @Expect(TestClass1.instancesCount(),0)

        var instance = SimpleIoc.default.getInstance<ITestClass>(key1)
        @Expect(TestClass1.instancesCount(),1)

        var instances = SimpleIoc.default.getAllInstances<ITestClass>()
        var firstinstance = instances.toArray()[0]
        @Expect(refEq((instance as Object).getOrThrow(), (firstinstance as Object).getOrThrow()))
    }

    @TestCase
    public func testDelayedCreationWithInterface() {
        // OK
        SimpleIoc.default.reset()
        TestClass1.reset()

        SimpleIoc.default.registerDerived<ITestClass, TestClass1>()
        @Expect(TestClass1.instancesCount(),0)

        var instance = SimpleIoc.default.getInstance<ITestClass>()
        @Expect(TestClass1.instancesCount(),1)

        var instances = SimpleIoc.default.getAllInstances<ITestClass>()
        var firstinstance: ITestClass = instances.toArray()[0]
        @Expect(refEq((instance as Object).getOrThrow(), (firstinstance as Object).getOrThrow()))
    }
}
