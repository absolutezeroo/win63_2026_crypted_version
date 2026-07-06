package com.sulake.habbo.friendbar.view
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class AbstractView extends _SafeCls_50
   {
      
      protected var _windowManager:_SafeCls_63;
      
      protected var _avatarManager:_SafeCls_581;
      
      protected var _localizationManager:_SafeCls_85;
      
      protected var _sessionDataManager:ISessionDataManager;
      
      protected var _tracking:_SafeCls_72;
      
      public function AbstractView(param1:_SafeCls_54, param2:uint, param3:_SafeCls_76)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_581):void
         {
            _avatarManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_72):void
         {
            _tracking = param1;
         })]);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_581 = "_-i1y"
 */
