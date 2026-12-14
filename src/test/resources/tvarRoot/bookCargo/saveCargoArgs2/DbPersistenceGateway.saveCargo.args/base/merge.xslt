<?xml version="1.0"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.1"
                xmlns:tvar="http://tvar/vpoint">
    <xsl:output method="xml"/>
    <xsl:variable name="unloadTime" select="//tvar:param[@name='unloadTime']"/>
    <xsl:variable name="eta" select="//tvar:param[@name='eta']"/>
    <xsl:template match="/">
        <xsl:apply-templates/>
    </xsl:template>


    <xsl:template match="tvar:fromTo">
      <xsl:apply-templates select="document(concat(.,'.xml'))"/>
    </xsl:template>
    <xsl:template match="tvar:delivery">
        <xsl:apply-templates select="document(concat(.,'.xml'))"/>
    </xsl:template>
    <xsl:template match="tvar:itinerary">
      <xsl:apply-templates select="document(concat(.,'.xml'))"/>
    </xsl:template>
    <xsl:template match="tvar:nextExpectedActivity">
        <xsl:apply-templates select="document(concat(.,'.xml'))"/>
    </xsl:template>




      <xsl:template match="tvar:arrivalDeadline">
        <xsl:apply-templates select="document(concat(.,'.xml'))"/>
      </xsl:template>
    <!--
      <xsl:template match="tvar:version">
        <xsl:apply-templates select="document(concat(.,'.xml'))"/>
      </xsl:template>
      -->
    <xsl:template match="tvar:routed">
        <xsl:apply-templates select="document(concat(.,'.xml'))"/>
    </xsl:template>
    <xsl:template match="tvar:param"/>
    <xsl:template match="tvar:eta">
        <xsl:apply-templates select="document(concat($eta,'.xml'))"/>
    </xsl:template>
    <xsl:template match="tvar:unloadTime"/>
    <xsl:template match="tvar:unloadTime">
        <xsl:apply-templates select="document(concat($unloadTime,'.xml'))"/>
    </xsl:template>
    <xsl:template match="node()[not(name()='emptyPlaceholder')]|@*">
        <xsl:copy>
            <xsl:apply-templates select="node()|@*"/>
        </xsl:copy>
    </xsl:template>
</xsl:stylesheet>