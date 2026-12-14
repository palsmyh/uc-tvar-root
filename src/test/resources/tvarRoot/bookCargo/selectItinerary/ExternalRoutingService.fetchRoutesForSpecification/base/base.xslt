<?xml version="1.0"?>
<xsl:stylesheet  xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.1"  xmlns:tvar="http://tvar/vpoint">
  <xsl:output method="xml"/>
  <xsl:template match="/">
    <xsl:apply-templates/>
  </xsl:template>
  <xsl:template match="tvar:alternativeRoutes">
    <tvar:alternativeRoutes>./alternativeRoutes/alternativeRoutesXX</tvar:alternativeRoutes>
  </xsl:template>
  <xsl:template match="tvar:loadTime">
    <tvar:param name="loadTime">./loadTime/loadTimeXX</tvar:param>
  </xsl:template>
  <xsl:template match="tvar:unloadTime">
    <tvar:param name="unloadTime">./unloadTime/unloadTimeXX</tvar:param>
  </xsl:template>
  <xsl:template match="node()|@*">
    <xsl:copy>
      <xsl:apply-templates select="node()|@*"/>
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>
