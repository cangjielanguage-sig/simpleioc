package simpleioc.test

import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*
import std.reflect.*
import simpleioc.*

@Test
public class SimpleIocTestCreationTimeTest{
    // 6个
    @TestCase
    public func testCreationOfMultipleInstances(){
        // OK
        SimpleIoc.default.reset()
        TestClassForCreationTime.reset()

        var classType: ClassTypeInfo = (TypeInfo.of<TestClassForCreationTime>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.register<TestClassForCreationTime>(constructorInfo)
        @Expect(TestClassForCreationTime.instancesCreated(), 0)

        SimpleIoc.default.getInstance<TestClassForCreationTime>();
        SimpleIoc.default.getInstance<TestClassForCreationTime>("Key1");
        SimpleIoc.default.getInstance<TestClassForCreationTime>("Key2");
        @Expect(TestClassForCreationTime.instancesCreated(), 3)
    }

    @TestCase
    public func testCreationTimeFordefaultInstance(){
        // OK
        SimpleIoc.default.reset()
        TestClassForCreationTime.reset()
        @Expect(TestClassForCreationTime.instancesCreated(),0)

        SimpleIoc.default.register<TestClassForCreationTime>()
        @Expect(TestClassForCreationTime.instancesCreated(),0)

        SimpleIoc.default.getInstance<TestClassForCreationTime>()
        @Expect(TestClassForCreationTime.instancesCreated(),1)

        SimpleIoc.default.getInstance<TestClassForCreationTime>()
        @Expect(TestClassForCreationTime.instancesCreated(),1)
    }

    @TestCase
    public func testCreationTimeForNamedInstance(){
        // OK
        SimpleIoc.default.reset()
        TestClassForCreationTime.reset()
        @Expect(TestClassForCreationTime.instancesCreated(),0)

        SimpleIoc.default.register<TestClassForCreationTime>()
        @Expect(TestClassForCreationTime.instancesCreated(),0)

        SimpleIoc.default.getInstance<TestClassForCreationTime>("KEY1")
        @Expect(TestClassForCreationTime.instancesCreated(),1)

        SimpleIoc.default.getInstance<TestClassForCreationTime>("KEY2")
        @Expect(TestClassForCreationTime.instancesCreated(),2)

        SimpleIoc.default.getInstance<TestClassForCreationTime>("KEY1")
        @Expect(TestClassForCreationTime.instancesCreated(),2)
    }

    @TestCase
    public func testCreationTimeWithFactory(){
        // OK
        SimpleIoc.default.reset()
        TestClassForCreationTime.reset()
        @Expect(TestClassForCreationTime.instancesCreated(),0)

        var classType: ClassTypeInfo = (TypeInfo.of<TestClassForCreationTime>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.register<TestClassForCreationTime>()
        @Expect(TestClassForCreationTime.instancesCreated(),0)

        SimpleIoc.default.getInstance<TestClassForCreationTime>()
        @Expect(TestClassForCreationTime.instancesCreated(),1)

        SimpleIoc.default.getInstance<TestClassForCreationTime>()
        @Expect(TestClassForCreationTime.instancesCreated(),1)
    }

    @TestCase
    public func testCreationTimeWithInterfaceFordefaultInstance(){
        // OK
        SimpleIoc.default.reset()
        TestClassForCreationTime.reset()
        @Expect(TestClassForCreationTime.instancesCreated(),0)

        SimpleIoc.default.registerDerived<ITestClass,TestClassForCreationTime>()
        @Expect(TestClassForCreationTime.instancesCreated(),0)

        SimpleIoc.default.getInstance<ITestClass>()
        @Expect(TestClassForCreationTime.instancesCreated(),1)

        SimpleIoc.default.getInstance<ITestClass>()
        @Expect(TestClassForCreationTime.instancesCreated(),1)
    }

    @TestCase
    public func testCreationTimeWithInterfaceForNamedInstance(){
        // OK
        SimpleIoc.default.reset()
        TestClassForCreationTime.reset()
        @Expect(TestClassForCreationTime.instancesCreated(),0)

        SimpleIoc.default.registerDerived<ITestClass,TestClassForCreationTime>()
        @Expect(TestClassForCreationTime.instancesCreated(),0)

        SimpleIoc.default.getInstance<ITestClass>("KEY1")
        @Expect(TestClassForCreationTime.instancesCreated(),1)

        SimpleIoc.default.getInstance<ITestClass>("KEY2")
        @Expect(TestClassForCreationTime.instancesCreated(),2)

        SimpleIoc.default.getInstance<ITestClass>("KEY1")
        @Expect(TestClassForCreationTime.instancesCreated(),2)
    }
}