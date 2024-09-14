package simpleioc.test

import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*
import std.reflect.*
import simpleioc.*

@Test
public class SimpleIocTestisRegisteredTest{
    // 5个
    @TestCase
    public func testIsClassregistered(){
        SimpleIoc.default.reset()
        @Expect(!SimpleIoc.default.isRegistered<TestClass1>())

        SimpleIoc.default.register<TestClass1>()
        @Expect(SimpleIoc.default.isRegistered<TestClass1>())

        SimpleIoc.default.getInstance<TestClass1>()
        @Expect(SimpleIoc.default.isRegistered<TestClass1>())

        SimpleIoc.default.unregister<TestClass1>();
        @Expect(!SimpleIoc.default.isRegistered<TestClass1>())
    }

    @TestCase
    public func testIsClassregisteredWithFactory(){
        SimpleIoc.default.reset()
        var instance = TestClass1()
        @Expect(!SimpleIoc.default.isRegistered<TestClass1>())

        var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.register<TestClass1>(constructorInfo)
        @Expect(SimpleIoc.default.isRegistered<TestClass1>())

        SimpleIoc.default.getInstance<TestClass1>()
        @Expect(SimpleIoc.default.isRegistered<TestClass1>())

        SimpleIoc.default.unregister<TestClass1>();
        @Expect(!SimpleIoc.default.isRegistered<TestClass1>())
    }

    @TestCase
    public func testIsClassregisteredWithFactoryAndKey(){
        SimpleIoc.default.reset()
        let key1 = "my key 1"
        let key2 = "my key 2"

        var instance = TestClass1()
        @Expect(!SimpleIoc.default.isRegistered<TestClass1>(key1))
        @Expect(!SimpleIoc.default.isRegistered<TestClass1>(key2))

        var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.register<TestClass1>(constructorInfo,key1)
        @Expect(SimpleIoc.default.isRegistered<TestClass1>(key1))
        @Expect(!SimpleIoc.default.isRegistered<TestClass1>(key2))

        SimpleIoc.default.getInstance<TestClass1>(key1)
        @Expect(SimpleIoc.default.isRegistered<TestClass1>(key1))

        SimpleIoc.default.unregister<TestClass1>(key1);
        @Expect(!SimpleIoc.default.isRegistered<TestClass1>(key1))
        @Expect(!SimpleIoc.default.isRegistered<TestClass1>(key2))
    }

    @TestCase
    public func testIsInterfaceregistered(){
        SimpleIoc.default.reset()
        @Expect(!SimpleIoc.default.isRegistered<ITestClass>())

        SimpleIoc.default.registerDerived<ITestClass, TestClass1>()
        @Expect(SimpleIoc.default.isRegistered<ITestClass>())

        SimpleIoc.default.getInstance<ITestClass>()
        @Expect(SimpleIoc.default.isRegistered<ITestClass>())

        SimpleIoc.default.unregister<ITestClass>();
        @Expect(!SimpleIoc.default.isRegistered<ITestClass>())
    }

    @TestCase
    public func testisRegisteredThenContinue(){
        SimpleIoc.default.reset()

        SimpleIoc.default.registerDerived<ITestClass, TestClass1>()
        SimpleIoc.default.registerDerived<ITestClass, TestClass1>()
    }
}