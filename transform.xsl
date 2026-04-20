<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:key name="courses-by-teacher" match="course" use="teachers/teacher" />

    <xsl:key name="courses-by-keyword" match="course" use="keywords/keyword" />

    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8" />
                <title>Наши курсы</title>
            </head>
            <body>
                <h1>Наши курсы</h1>

                <!--задание1-->
                <h3>Курсы, которые читает Борисов И.О.</h3>
                <ul>
                    <xsl:for-each select="key('courses-by-teacher', 'Борисов И.О.')">
                        <li><xsl:value-of select="title" /></li>
                    </xsl:for-each>
                </ul>

                <!--задание2-->
                <h3>Курсы, которые используют XML</h3>
                <ul>
                    <xsl:for-each select="key('courses-by-keyword', 'XML')">
                        <li><xsl:value-of select="title" /></li>
                    </xsl:for-each>
                </ul>

                <!--задание3-->
                <h3>Курсы, которые читает Борисов И.О. и в которых есть тема XSLT</h3>
                <ul>
                    <xsl:for-each select="key('courses-by-teacher', 'Борисов И.О.')">
                        <xsl:if test="keywords/keyword = 'XSLT'">
                            <li><xsl:value-of select="title" /></li>
                        </xsl:if>
                    </xsl:for-each>
                </ul>

            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>