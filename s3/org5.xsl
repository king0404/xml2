<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:key name="deptKey" match="emp" use="@dept"/>

    <xsl:template match="/">
        <html>
        <body>
            <h2>Employees Grouped by Department</h2>
            <xsl:for-each select="org/emp[generate-id() = generate-id(key('deptKey', @dept)[1])]">
                <h3>Department: <xsl:value-of select="@dept"/></h3>
                <table border="1" cellpadding="5">
                    <tr>
                        <th>Name</th><th>Salary</th><th>Employee ID</th>
                    </tr>
                    <xsl:for-each select="key('deptKey', @dept)">
                        <tr>
                            <td><xsl:value-of select="name"/></td>
                            <td><xsl:value-of select="sal"/></td>
                            <td><xsl:value-of select="@eid"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
            </xsl:for-each>
        </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
