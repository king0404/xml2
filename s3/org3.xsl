<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">
<html><body>
    <table border="2"><tr>
    <th>Name</th>
    <th>Salary</th>
    <th>Dept</th>
  <th>Sum</th>
    </tr>
    <xsl:for-each select="org/emp">

    <tr>
    <td><xsl:value-of select="name"></xsl:value-of></td>
    <td><xsl:value-of select="sal"></xsl:value-of></td>
        <td><xsl:value-of select="@dept"></xsl:value-of></td>

    </tr>
    </xsl:for-each>
    <tr> <td><xsl:value-of select="sum(org/emp/sal)"></xsl:value-of></td></tr>
    </table>
</body></html>
</xsl:template>


</xsl:stylesheet>


 