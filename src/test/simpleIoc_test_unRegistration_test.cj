package simpleioc.test

import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*
import std.reflect.*
import simpleioc.*

@Test
public class SimpleIocTestUnregistrationTest{
    @TestCase
    public func testunregisterClass(){
        SimpleIoc.default.reset()
        SimpleIoc.default.register<TestClass1>()

        var instance1 = SimpleIoc.default.getInstance<TestClass1>()
        SimpleIoc.default.unregister<TestClass1>()

        try{
            SimpleIoc.default.getInstance<TestClass1>()
        }catch(e: Exception){}
    }

    @TestCase
    public func testunregisterAndImmediateregisterWithInterface(){
        SimpleIoc.default.reset()

        SimpleIoc.default.registerDerived<ITestClass,TestClass1>()
        @Expect(SimpleIoc.default.isRegistered<ITestClass>())

        SimpleIoc.default.unregister<ITestClass>();
        @Expect(!SimpleIoc.default.isRegistered<ITestClass>())

        SimpleIoc.default.registerDerived<ITestClass,TestClass1>()
        @Expect(SimpleIoc.default.isRegistered<ITestClass>())
    }

    @TestCase
    public func testunregisterInstanceAndGetNewInstance(){
        SimpleIoc.default.reset()
        SimpleIoc.default.register<TestClass1>()

        var instance1 = SimpleIoc.default.getInstance<TestClass1>();
        SimpleIoc.default.unregister(instance1);

        var instance2 = SimpleIoc.default.getInstance<TestClass1>();
        @Expect(instance1.identifier == instance2.identifier, false)
    }

    @TestCase
    public func testunregisterdefaultInstance(){
        SimpleIoc.default.reset()
        SimpleIoc.default.register<TestClass1>()
        @Expect(SimpleIoc.default.isRegistered<TestClass1>())
        @Expect(!SimpleIoc.default.containsCreated<TestClass1>())

        var instance1 = SimpleIoc.default.getInstance<TestClass1>()
        @Expect(SimpleIoc.default.isRegistered<TestClass1>())
        @Expect(SimpleIoc.default.containsCreated<TestClass1>())

        var instance2 = SimpleIoc.default.getInstance<TestClass1>()
        @Expect(refEq(instance1,instance2))
        
        SimpleIoc.default.unregister(instance1)
        @Expect(SimpleIoc.default.isRegistered<TestClass1>())
        @Expect(!SimpleIoc.default.containsCreated<TestClass1>())

        var instance3 = SimpleIoc.default.getInstance<TestClass1>()
        @Expect(!refEq(instance1,instance3))
    }

    @TestCase
    public func TestunregisterKeyedInstance(){
        SimpleIoc.default.reset()
        SimpleIoc.default.register<TestClass1>()
        @Expect(SimpleIoc.default.isRegistered<TestClass1>())
        @Expect(!SimpleIoc.default.containsCreated<TestClass1>())

        let key = "key1"
        var instance1 = SimpleIoc.default.getInstance<TestClass1>(key)
        @Expect(SimpleIoc.default.isRegistered<TestClass1>())
        @Expect(SimpleIoc.default.containsCreated<TestClass1>())

        var instance2 = SimpleIoc.default.getInstance<TestClass1>(key)
        @Expect(refEq(instance1,instance2))
        
        SimpleIoc.default.unregister(instance1)
        @Expect(SimpleIoc.default.isRegistered<TestClass1>())
        @Expect(!SimpleIoc.default.containsCreated<TestClass1>())

        var instance3 = SimpleIoc.default.getInstance<TestClass1>(key)
        @Expect(!refEq(instance1,instance3))
    }
}