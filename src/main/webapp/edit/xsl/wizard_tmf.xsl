<?xml version="1.0" encoding="utf-8" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:node="org.mmbase.bridge.util.xml.NodeFunction"
  xmlns:date="org.mmbase.bridge.util.xml.DateFormat"
  extension-element-prefixes="node date">
  <!--
    wizard_tinymce.xsl

    To use the tinymce html editor, place it in the xsl directory of the application calling the wizard.

    You need to download tinymce, and unpack the entire directory in the wizard templates directory (this
    creates a tinymce directory).
    If you have the source, you can use the editwizard build script to download and extract tinymce ('ant tinymce').

    @author Pierre van Rooden
    @version $Id: wizard_teleacnot.xsl,v 1.5 2008/08/13 14:23:17 telnotap Exp $

    This xsl uses Xalan functionality to call java classes
    to format dates and call functions on nodes
    See the xmlns attributes of the xsl:stylesheet
  -->

  <xsl:import href="xsl/wizard.xsl"/>

  <!-- TinyMCE requires standards mode -->
  <xsl:output
    method="html"
    encoding="utf-8"
    omit-xml-declaration="yes"
    indent="no"
    doctype-system="about:legacy-compat" />

  <!-- ================================================================================
    The following things can be overriden to customize the appearance of wizard
    ================================================================================ -->
  
  <xsl:variable name="BodyOnLoad">doOnLoad_ew(); start_validator();</xsl:variable>
  
  <xsl:template name="tmfstyle">
    <link rel="stylesheet" type="text/css" href="{$ew_context}/edit/css/edit.css" />
  </xsl:template>

  <xsl:template name="javascript-html">
    <xsl:call-template name="tmfstyle" />
    <script type="text/javascript" src="../../../tinymce/tinymce.min.js">
      <xsl:comment>help IE</xsl:comment>
    </script>
    <script type="text/javascript">
          <xsl:text disable-output-escaping="yes">
            <![CDATA[
tinymce.init({
    selector: 'textarea.htmlarea',
    content_css: '../../../../edit/css/tiny_mce.css',
    plugins: ['code', 'link', 'lists', 'fullscreen'],
    toolbar: 'undo redo | formatselect | bold italic | bullist numlist | link unlink | code | fullscreen',
    block_formats: 'Paragraph=p; Header 1=h1; Header 2=h2; Header 3=h3; Header 4=h4; Blockquote=blockquote; Pre=pre',
    extended_valid_elements: 'video[controls|src|width|height|poster|class],audio[controls|src|width|height|poster|class],source[type|src]',
    entity_encoding: 'raw',
    relative_urls: false,
    forced_root_block: 'p',
    branding: false,
    menubar: false,
    setup: function (editor) {
        editor.on('change input blur', function () {
            editor.save();
            if (typeof validator !== 'undefined') {
                validator.validate(editor.getElement());
            }
        });
    }
});

// Overrides editwizard.jsp: in standards mode a unitless style.height is ignored,
// leaving #editform unbounded while body has overflow: hidden.
function resizeEditTable() {
    var editform = document.getElementById("editform");
    var buttonbar = document.getElementById("commandbuttonbar");
    if (!editform || !buttonbar) return;
    var top = editform.getBoundingClientRect().top + window.pageYOffset;
    var height = window.innerHeight - top - buttonbar.offsetHeight;
    editform.style.height = Math.max(height, 100) + "px";
}
          ]]></xsl:text>
    </script>
  </xsl:template>

  <!-- turn off datepicker (doesn't work properly) -->
  <xsl:template name="javascript-date-picker">
  </xsl:template>

  <xsl:template name="date-picker">
  </xsl:template>


  <!-- show field description as help text -->
  <xsl:template name="fieldintro">
     <xsl:if test="description and @ftype!='data'">
     <!-- <xsl:if test="description"> -->
       <div class="fieldintro"><xsl:call-template name="i18n">
         <xsl:with-param name="nodes" select="description" />
       </xsl:call-template></div>
     </xsl:if>
  </xsl:template>

  <xsl:template name="ftype-datetime-date">
    <input class="date" name="internal_{@fieldname}_day" super="{@fieldname}" type="text" value="{date:getDay(string(value), string($timezone))}" size="3" maxlength="2"/>
    <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
    <select name="internal_{@fieldname}_month" super="{@fieldname}">
      <xsl:call-template name="optionlist_months">
        <xsl:with-param name="selected" select="date:getMonth(string(value), string($timezone))" />
      </xsl:call-template>
    </select>
    <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
    <input class="date" name="internal_{@fieldname}_year" super="{@fieldname}" type="text" value="{date:getYear(string(value), string($timezone))}" size="5" maxlength="4"/>
  </xsl:template>

</xsl:stylesheet>
