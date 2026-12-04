<?xml version="1.0"?>
<xsl:stylesheet  xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.1"  xmlns:tvar="http://tvar/vpoint">
  <xsl:output method="xml"/>
  <xsl:template match="/">
    <xsl:apply-templates/>
  </xsl:template>
  <xsl:template match="tvar:trackingId">
    <tvar:trackingId>./trackingId/trackingIdXX</tvar:trackingId>
  </xsl:template>
  <xsl:template match="tvar:delivery">
    <tvar:args>./delivery/deliveryXX</tvar:args>
  </xsl:template>
  <xsl:template match="tvar:legs">
    <tvar:args>./legs/legsXX</tvar:args>
  </xsl:template>
  <xsl:template match="tvar:route">
    <tvar:args>./route/routeXX</tvar:args>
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
