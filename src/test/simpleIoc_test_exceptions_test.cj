package simpleioc.test

import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*
import std.reflect.*
import simpleioc.*

@Test
public class SimpleIocTestExceptionsTest{
    // 2个
    @TestCase
    public func testViewModelExceptionsInConstructor(){
        // OK
        var excption1 = Exception()
        var excption2 = excption1
        var excption3 = excption1

        if (!SimpleIoc.default.isRegistered<TestViewModelForExceptions>()) {
            SimpleIoc.default.register<TestViewModelForExceptions>()
        }

        try{
            SimpleIoc.default.getInstance<TestViewModelForExceptions>()
        }catch (e: Exception) {
            excption2 = e
        }
        @Expect(!refEq(excption1,excption2))
    }

    @TestCase
    public func testViewModelWithMultipleConstructors(){
        // OK
        if (!SimpleIoc.default.isRegistered<TestViewModelForMultiConstructors>()) {
            SimpleIoc.default.register<TestViewModelForMultiConstructors>()
        }

        if (!SimpleIoc.default.isRegistered<IService>()) {
            SimpleIoc.default.registerDerived<IService, Service>()
        }
        SimpleIoc.default.getInstance<TestViewModelForMultiConstructors>()
    }
}

public class TestViewModelForExceptions{
    public testViewModelForExceptions(){
        throw Exception("This is a test exception")
    }
}

public class TestViewModelForMultiConstructors{
    private var _service: IService

    public init(){
        _service = Service()
    }

    @Principal
    public init(service: IService){
        _service = service
    }
}

public interface IService{}

public class Service <: IService{}