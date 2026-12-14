<?xml version="1.0"?>
<xsl:stylesheet  xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.1"
                 xmlns:tvar="http://tvar/vpoint">
  <xsl:output method="xml"/>
  <xsl:template match="/">
    <xsl:apply-templates/>
  </xsl:template>
  <xsl:variable name="eta" select="//tvar:param[@name='eta']"/>

  <xsl:template match="tvar:fromTo">
    <tvar:fromTo>./fromto/fromToXX</tvar:fromTo>
  </xsl:template>
  <xsl:template match="tvar:arrivalDeadline">
    <tvar:arrivalDeadline>./arrivalDeadline/arrivalDeadlineXX</tvar:arrivalDeadline>
  </xsl:template>
  <xsl:template match="tvar:delivery">
    <tvar:delivery>./delivery/deliveryXX</tvar:delivery>
  </xsl:template>

  <xsl:template match="tvar:nextExpectedActivity">
    <tvar:nextExpectedActivity>./nextExpectedActivity/nextExpectedActivityXX</tvar:nextExpectedActivity>
  </xsl:template>
  <xsl:template match="tvar:routed">
    <tvar:routed>./routed/routedXX</tvar:routed>
  </xsl:template>
  <xsl:template match="tvar:version">
    <tvar:version>./version/versionXX</tvar:version>
  </xsl:template>
  <xsl:template match="tvar:param"/>
  <xsl:template match="tvar:eta">
    <xsl:apply-templates select="document(concat(eta,'.xml'))"/>
  </xsl:template>
  <xsl:template match="node()|@*">
    <xsl:copy>
      <xsl:apply-templates select="node()|@*"/>
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>
