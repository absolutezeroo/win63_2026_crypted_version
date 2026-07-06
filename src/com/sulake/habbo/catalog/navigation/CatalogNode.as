package com.sulake.habbo.catalog.navigation
{
   import _SafePkg_1716._SafeCls_3551;
   
   public class CatalogNode implements ICatalogNode
   {
      
      private static const ICON_PREFIX:String = "icon_";
      
      private var _depth:int = 0;
      
      private var _localization:String = "";
      
      private var _SafeStr_7494:int = -1;
      
      private var _pageName:String = "";
      
      private var _SafeStr_8544:int = 0;
      
      private var _children:Vector.<ICatalogNode>;
      
      private var _offerIds:Vector.<int>;
      
      private var _navigator:_SafeCls_1783;
      
      private var _parent:ICatalogNode;
      
      public function CatalogNode(param1:_SafeCls_1783, param2:_SafeCls_3551, param3:int, param4:ICatalogNode)
      {
         super();
         _depth = param3;
         _parent = param4;
         _navigator = param1;
         _localization = param2.localization;
         _SafeStr_7494 = param2.pageId;
         _pageName = param2.pageName;
         _SafeStr_8544 = param2.icon;
         _children = new Vector.<ICatalogNode>(0);
         _offerIds = param2.offerIds;
      }
      
      public function get isOpen() : Boolean
      {
         return false;
      }
      
      public function get depth() : int
      {
         return _depth;
      }
      
      public function get isBranch() : Boolean
      {
         return _children.length > 0;
      }
      
      public function get isLeaf() : Boolean
      {
         return _children.length == 0;
      }
      
      public function get visible() : Boolean
      {
         return false;
      }
      
      public function get localization() : String
      {
         return _localization;
      }
      
      public function get pageId() : int
      {
         return _SafeStr_7494;
      }
      
      public function get pageName() : String
      {
         return _pageName;
      }
      
      public function get children() : Vector.<ICatalogNode>
      {
         return _children;
      }
      
      public function get offerIds() : Vector.<int>
      {
         return _offerIds;
      }
      
      public function get navigator() : _SafeCls_1783
      {
         return _navigator;
      }
      
      public function get parent() : ICatalogNode
      {
         return _parent;
      }
      
      public function set parent(param1:ICatalogNode) : void
      {
      }
      
      public function dispose() : void
      {
         for each(var _loc1_ in _children)
         {
            _loc1_.dispose();
         }
         _children = null;
         _offerIds = null;
         _navigator = null;
         _parent = null;
         _pageName = "";
         _localization = "";
      }
      
      public function addChild(param1:ICatalogNode) : void
      {
         if(param1 == null)
         {
            return;
         }
         _children.push(param1);
      }
      
      public function activate() : void
      {
      }
      
      public function deactivate() : void
      {
      }
      
      public function open() : void
      {
      }
      
      public function close() : void
      {
      }
      
      public function get iconName() : String
      {
         if(_SafeStr_8544 < 1)
         {
            return "";
         }
         return "icon_" + _SafeStr_8544.toString();
      }
      
      public function get offsetV() : int
      {
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1783 = "_-V3"
 * @identifier _SafeCls_3551 = "_-7g"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_7494 = "_-N2s"
 * @identifier _SafeStr_8544 = "_-PV"
 */
