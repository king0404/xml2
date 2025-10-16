<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:template match="/">
        <html>
        <body>
            <h2>Highest Paid Employee</h2>
            <xsl:for-each select="org/emp[sal = max(org/emp/sal)]">
                <p>Name: <b><xsl:value-of select="name"/></b></p>
                <p>Department: <b><xsl:value-of select="@dept"/></b></p>
                <p>Salary: <b><xsl:value-of select="sal"/></b></p>
            </xsl:for-each>
        </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
