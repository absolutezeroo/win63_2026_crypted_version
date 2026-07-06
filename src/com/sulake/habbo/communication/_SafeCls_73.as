package com.sulake.habbo.communication
{
   import com.hurlant.math.BigInteger;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.encryption.IEncryption;
   import com.sulake.core.communication.handshake._SafeCls_2089;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.IUnknown;
   import flash.events.IEventDispatcher;
   
   public interface _SafeCls_73 extends IUnknown
   {
      
      function disconnect() : void;
      
      function get connection() : IConnection;
      
      function get mode() : int;
      
      function get suggestedLoginActions() : Array;
      
      function set suggestedLoginActions(param1:Array) : void;
      
      function set mode(param1:int) : void;
      
      function set tcpNoDelay(param1:Boolean) : void;
      
      function get port() : int;
      
      function updateHostParameters() : void;
      
      function initConnection(param1:String) : void;
      
      function renewSocket() : void;
      
      function addHabboConnectionMessageEvent(param1:IMessageEvent) : IMessageEvent;
      
      function removeHabboConnectionMessageEvent(param1:IMessageEvent) : void;
      
      function initializeEncryption() : IEncryption;
      
      function initializeKeyExchange(param1:BigInteger, param2:BigInteger) : _SafeCls_2089;
      
      function setMessageQueueErrorDebugData() : void;
      
      function createHabboWebApiSession(param1:_SafeCls_83, param2:String) : _SafeCls_1762;
      
      function getHabboWebApiSession() : _SafeCls_1762;
      
      function resetHabboWebApiSession() : void;
      
      function get events() : IEventDispatcher;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_83 = "_-813"
 * @identifier _SafeCls_1762 = "_-N1N"
 * @identifier _SafeCls_2089 = "_-R1Z"
 */
