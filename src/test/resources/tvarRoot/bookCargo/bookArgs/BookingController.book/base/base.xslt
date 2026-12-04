<?xml version="1.0"?>
<xsl:stylesheet  xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.1"  xmlns:tvar="http://tvar/vpoint">
  <xsl:output method="xml"/>
  <xsl:template match="/">
    <xsl:apply-templates/>
  </xsl:template>
  <xsl:template match="tvar:fromTo">
    <tvar:fromTo>./fromTo/fromToXX</tvar:fromTo>
  </xsl:template>
  <xsl:template match="tvar:deliveryDeadline">
    <tvar:deliveryDeadline>./deliveryDeadline/deliveryDeadlineXX</tvar:deliveryDeadline>
  </xsl:template>
  <xsl:template match="node()|@*">
    <xsl:copy>
      <xsl:apply-templates select="node()|@*"/>
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>
