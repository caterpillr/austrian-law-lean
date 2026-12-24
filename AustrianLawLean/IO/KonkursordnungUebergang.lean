import AustrianLawLean.ABGB.UebergangAnknuepfung
import AustrianLawLean.GmbHG.Uebergang1994
import AustrianLawLean.IO.InsolvenzBanken
import AustrianLawLean.IO.InsolvenzUebergang

/-!
# Welche Fassung der Konkursordnung galt (Übergangsartikel 1982 bis 2009)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), Übergangsbestimmungen aus Änderungsgesetzen, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Nach dem Änderungsgesetz: BGBl. Nr. 370/1982 Art. 11 § 8 (`NOR12160180`), BGBl. Nr. 343/1989 Art. 41 (`NOR12160181`), BGBl. Nr. 628/1991 Art. 34 (`NOR12160182`), BGBl. Nr. 974/1993 Art. 4 (`NOR12160292`), BGBl. Nr. 153/1994 Art. 8 (`NOR12160295`), BGBl. Nr. 624/1994 Art. 10 § 2 (`NOR12160305`), BGBl. I Nr. 114/1997 Art. 12 (`NOR12160333`), BGBl. I Nr. 73/1999 Art. 4 (`NOR12160380`), BGBl. I Nr. 98/2001 Art. 96 (`NOR40021816`), BGBl. I Nr. 75/2002 Art. 6 (`NOR40030244`), BGBl. I Nr. 36/2003 Art. 6 §§ 1 und 2 (`NOR40041896`, `NOR40041897`), BGBl. I Nr. 92/2003 Art. 6 (`NOR40045690`), BGBl. I Nr. 152/2004 Art. 6 (`NOR40059873`), BGBl. I Nr. 8/2006 Art. 11 §§ 2 bis 9 (`NOR40073792`, `NOR40073793`, `NOR40073795`, `NOR40073796`, `NOR40073797`, `NOR40073798`, `NOR40073799`, `NOR40073800`), BGBl. I Nr. 75/2009 Art. 18 §§ 1 und 4 (`NOR40109635`, `NOR40109636`). Nur Hinweise auf Unionsrecht: BGBl. I Nr. 98/2014 Art. 1 (`NOR40166919`), BGBl. I Nr. 34/2015 Art. 1 (`NOR40168782`), BGBl. I Nr. 43/2016 Art. 15 (`NOR40181498`), BGBl. I Nr. 107/2017 Art. 1 (`NOR40194650`).

Den Tag des Inkrafttretens lässt das RIS bei zwei Artikeln weg. Er ist im Bundesgesetzblatt nachgelesen: Art. XII Abs 1 BGBl. I Nr. 114/1997 (Seite 1459: ab 1. Oktober 1997, soweit die folgenden Absätze nichts anderes sagen; Abs 4 nennt für § 2 KO und Teile von AO und BWG den Tag nach der Kundmachung), Art. V BGBl. I Nr. 152/2004 (Strafbestimmungen ab 1. März 2005). Dazu in alter Fassung gelesen: § 142 (1994), §§ 77a, 121, 130, 174, 182, 193 und 200 (1998), §§ 2, 173a und 174 KO (2000).

Das RIS führt diese Artikel bei der Insolvenzordnung unter ihrer Nummer im Änderungsgesetz; darum kommen „Art. 1“, „Art. 4“ und „Art. 6“ mehrfach vor. Anlage 1 (`NOR40237147`) ist im RIS ohne Text. Die Reformen ab 2010 rechnet `IO.InsolvenzUebergang`.

* **Bis 30. Juni 2010 hieß das Gesetz Konkursordnung (KO).** Es wurde oft geändert. Jede Änderung sagt, für welche Fälle sie gilt.
* **Meist zählt der Tag, an dem der Konkurs eröffnet wurde.** Bei einem wieder aufgenommenen Konkurs zählt in den meisten Gesetzen der Tag des Wiederaufnahmebeschlusses.
* **Manchmal zählt ein anderer Tag:** der Tag eines Antrags, eines Geschäfts, einer Entscheidung oder einer Arbeit.
* **Privatkonkurs:** Es gibt ihn seit 1. Jänner 1995. Auch in älteren Konkursen konnte man ab diesem Tag die Schuldenbefreiung beantragen.
* **Ediktsdatei:** Erst seit 1. Jänner 2000 zählt die Bekanntmachung im Internet. Davor zählte der Anschlag an der Gerichtstafel.
* **Zwei Tage zugleich:** Einige Regeln von 1997 und 1999 gelten erst ab 1. Jänner 2000, und nur in Konkursen, die unter die Novelle fallen.

Nur wenige alte Verfahren laufen noch. Wichtig bleiben die Regeln, wenn heute über alte Geschäfte, alte Entscheidungen oder einen wieder aufgenommenen Konkurs gestritten wird.

## Rechtsprechung

Abfrage am 24. Dezember 2026: Unter den Artikelnummern der KO führt das RIS nichts, unter „IRÄG 1994 ArtVIII“ einen Rechtssatz (Justiz). Unter „KO §173a“ sind es 9, alle gelesen. In den Entscheidungstexten der Justiz nach den Namen der Änderungsgesetze und den Stichtagen gesucht. VwGH: nur unter den Artikelnummern abgefragt, 0 Treffer. VfGH: nicht abgefragt. Gelesen sind die maßgeblichen Stellen in den Volltexten von 9 ObA 2014/96h, OLG Wien 3 R 59/96k, 8 Ob 231/98y, 8 Ob 342/98x, 8 Ob 168/00i, 8 Ob 214/00d, 8 Ob 139/01a, 8 ObA 239/01g, 5 Ob 249/07i, 8 Ob 104/11v, 8 Ob 88/24k.

* **OGH 9 ObA 2014/96h, RS0097912** (zur KO, 1996): § 25 KO in der Fassung von 1994 gilt nur für Konkurse, die nach dem 28. Februar 1994 eingeleitet wurden, »ohne daß es darauf ankommt, ob der Konkurs als Anschlußkonkurs eröffnet wird«.
* **OLG Wien 3 R 59/96k** (zur KO, 1996): ebenso, ausdrücklich für einen Konkurs nach einem älteren Ausgleichsverfahren.
* **OGH 8 ObA 239/01g, RS0116253** (zur KO, 2002): Ausgleich und amtswegiger Anschlusskonkurs sind »einheitlich zu sehen«. Es zählt der »Tag der Eröffnung des Ausgleichsverfahrens«, dort für die Novelle von 1997.
* **OGH 8 Ob 342/98x** (zur KO, 1999): Antrag auf Abschöpfung in einem Konkurs von 1992. Dafür bleibt das bisherige Gericht zuständig, weil Art IV Abs 3 nicht auf § 182 KO verweist. Den Antrag wies der OGH aus einem anderen Grund ab.
* **OGH 8 Ob 231/98y** (zur KO, 1998): Bis Ende 1999 zählte für den Beginn der Rekursfrist nur der Anschlag an der Gerichtstafel des Konkursgerichts, nicht die Zeitung und nicht der Brief.
* **OGH RS0110969, RS0036582, RS0065237, 8 Ob 168/00i, 8 Ob 214/00d, 8 Ob 139/01a** (zur KO, 1998 bis 2001): Die Frist beginnt mit der Bekanntmachung, nicht mit dem Brief. Das gilt auch »nach dem 1. 1. 2000«, wenn sie »gemäß § 173a KO durch Aufnahme in die Insolvenzdatei erfolgte«.
* **OGH 5 Ob 249/07i** (zur KO, 2008): § 8a KO gilt für Konkurse, die nach dem 28. Februar 2006 eröffnet wurden.
* **OGH 8 Ob 104/11v** (2011, vorweg bemerkt): In älteren Verfahren gilt nach der Reform von 2010 weiter die Konkursordnung, außer bei den Verfahrensregeln der §§ 252 ff IO.
* **OGH 8 Ob 88/24k** (2024): Auf eine Morgengabe, die 1998 vereinbart wurde, sind wegen Art 18 § 4 weiter die alten Regeln über Ehepakte anzuwenden.

## Befunde

* **Ein alter Konkurs wird durch die Wiederaufnahme nur zum Teil zum neuen Fall** (`ko_wiederaufnahme_heute`): Ein Konkurs von 1990, der 2027 wieder aufgenommen wird, fällt unter jede Neuerung, bei der das Gesetz die Wiederaufnahme nennt. Bei den anderen ist es nicht geklärt, etwa auch bei § 279 Abs 1 und § 282 Abs 2 IO.
* **Bei sechs der 13 Neuerungen sagt das Gesetz nichts zur Wiederaufnahme** (`ko_wiederaufnahme_luecke`), darunter der Privatkonkurs und die Regeln über Auslandsverfahren: Hier bleibt die Antwort `offen`.
* **Nach einem Ausgleich zählt bei vier Novellen der Tag des Ausgleichs** (`ko_anschlusskonkurs`): Für 1997 hat der OGH es entschieden, die Novellen von 1999, 2002 (Juli) und 2004 haben denselben Wortlaut. Bei den anderen ist es nicht geklärt. Für die Reform von 2010 steht es im Gesetz (§ 273 Abs 2 IO).
* **Banken und Versicherungen:** dieselben Stichtage wie in `IO.InsolvenzBanken` (`ko_banken_gleich`).
* **Novelle von 1994:** Verglichen ist nur Art I Z 4 ohne Ausgleich und ohne Wiederaufnahme (`ko_novelle1994_gleich`), und nur mit der Lesart „nur spätere Verfahren“. In zwei Punkten antwortet `GmbHG.Uebergang1994` anders: Nach dem Wortlaut sagt es für ältere Verfahren „nicht geregelt“. Und es kennt den Ausgleich nicht, sagt also `besteht`, wo hier `offen` steht.
* **Der Privatkonkurs gibt nur eine Antwort** (`ko_privatkonkurs_eine_antwort`): Was Abs 3 nicht eigens regelt, richtet sich nach `Novelle.anwendbar`.

## Auslegung

* **„sind auf Verfahren anzuwenden, die nach dem … eröffnet werden“:** Für ältere Verfahren gilt die Neuerung nicht (`ausgeschlossen`). So lesen es RS0097912 (»nur«) und RS0116253 (»nicht anwendbar«).
* **Wiederaufnahme, wo das Gesetz schweigt:** Wurde der Konkurs vor dem Stichtag eröffnet und danach wieder aufgenommen, ist die Antwort `offen`. War er schon nach dem Stichtag eröffnet, gilt die Neuerung. Für den Tag der ersten Eröffnung spricht OLG Wien 3 R 59/96k: Die Wiederaufnahme sei 1994 als »Spezialfall vorsorglich ausdrücklich geregelt« worden, ohne eine solche Regel gelte die allgemeine. Entschieden hat es das für den Ausgleich, nicht für die Wiederaufnahme.
* **„eingeleitet“** (1993 und 1994) heißt hier: eröffnet. So liest es 9 ObA 2014/96h für 1994; für die Novelle von 1993 ist es übertragen.
* **„(Konkurs, Anschlußkonkurs, Ausgleichsverfahren)“:** RS0116253 betrifft die Novelle von 1997. Das Modell überträgt ihn auf die Novellen mit derselben Klammer (1999, Juli 2002, 2004).
* **Regeln ab 1. Jänner 2000** (`SpaeteRegel`): Die eigenen Absätze ändern nur den Tag des Inkrafttretens. In welchen Konkursen die Regeln gelten, sagt weiter der allgemeine Satz der Novelle.
* **Anschlusskonkurs nach einem Ausgleich** (`ausgleich`): gemeint ist nur ein Konkurs, den das Gericht von Amts wegen daran angeschlossen hat; nur davon handelt RS0116253.
* **Wird ein Anschlusskonkurs wieder aufgenommen,** zählt der Tag der Wiederaufnahme, wo das Gesetz ihn nennt.
* **„nach dem In-Kraft-Treten“** (§ 32 Abs 2, BGBl. I Nr. 92/2003): ab dem 1. Jänner 2004, diesen Tag eingeschlossen (`Einzelregel.anfechtung2004`).
* **Eigenkapitalersatz (§ 12b):** Art VI Abs 3 schränkt Abs 2 nur weiter ein. In Konkursen von vor 2004 gilt § 12b darum nie.
* **Bekanntmachungen vor dem 1. Oktober 1997** rechnet das Modell nicht; erst an diesem Tag trat Art XII Abs 5 in Kraft (Abs 1).
* **Bekanntmachung in älteren Konkursen:** `Bekanntmachung.gebot` und `massgeblicherOrt` fragen nicht, wann der Konkurs eröffnet wurde. Sie gelten sicher für Konkurse, die nach dem 30. September 1997 eröffnet wurden. Für ältere ist es nicht geklärt: Art XII Abs 6 nimmt Abs 5 von seinem Stichtag aus, und der OGH stellt ab 2000 nur auf den Tag der Bekanntmachung ab, ohne einen älteren Konkurs zu nennen. `SpaeteRegel.insolvenzdatei2000` antwortet dort `offen`.
* **Seit 2000 nur noch die Datei:** § 173a KO sagt, dass die Bekanntmachung »durch Aufnahme in die Insolvenzdatei« erfolgt, und Art XII Abs 5 schreibt Tafel und Zeitungen nur „Bis zu diesem Zeitpunkt“ vor. Darum steht für die alten Orte „nicht vorgesehen“.

## Spannungen

### Konkurs nach einem Ausgleich: Der OGH stellt einmal auf den Konkurs ab, einmal auf den Ausgleich
**Art:** Gerichte

**Wortlaut:** Art XII Abs 6 BGBl. I Nr. 114/1997: „auf Verfahren (Konkurs, Anschlußkonkurs, Ausgleichsverfahren) anzuwenden, die nach dem 30. September 1997 eröffnet werden“ (`NOR12160333`). Art VIII Abs 3 BGBl. Nr. 153/1994: „auf Verfahren anzuwenden, die nach dem 28. Februar 1994 eingeleitet werden“ (`NOR12160295`).

**Rechtsprechung:** OGH 9 ObA 2014/96h, RS0097912, 14. Februar 1996: Es zählt der Tag des Konkurses. OGH 8 ObA 239/01g, RS0116253, 28. März 2002: »insolvenzrechtlicher Novellen« sind für beide Verfahren einheitlich zu sehen, es zählt der »Tag der Eröffnung des Ausgleichsverfahrens«. Die spätere Entscheidung nennt die frühere in dieser Frage nicht.

**Einordnung:** Die Novelle von 1997 nennt in der Klammer auch das Ausgleichsverfahren, die von 1994 nicht. Damit lassen sich beide Entscheidungen vereinbaren; der OGH sagt das aber nicht.

**Modell:** `Novelle.anwendbar` antwortet `offen`, wenn nur der Konkurs nach dem Stichtag liegt, für die Novellen von 1997, 1999, Juli 2002 und 2004 `ausgeschlossen` (`ko_anschlusskonkurs`).

## Zeitlicher Bereich

* Das Modul rechnet selbst mit den Stichtagen, von 1989 bis 2009. Welche Fassung davor galt, sagt es nicht.

## Nicht modelliert

* Der Inhalt der alten Fassungen und die Ausgleichsordnung.
* @nicht-modelliert art11p8@NOR12160180/abs1: Verweise auf geänderte Bestimmungen gelten für die neuen.
* @nicht-modelliert art11p8@NOR12160180/abs2: Ersatz der alten Klassen von Konkursforderungen in anderen Gesetzen.
* @nicht-modelliert art41@NOR12160181/z1: Inkrafttreten am 1. August 1989.
* @nicht-modelliert art34@NOR12160182/abs1: Exekutionsverfahren, siehe `EO.Uebergang1991`.
* @nicht-modelliert art34@NOR12160182/abs2: Exekutionen auf laufende Leistungen, siehe `EO.Uebergang1991`.
* @nicht-modelliert art34@NOR12160182/abs3: wie Abs 2.
* @nicht-modelliert art34@NOR12160182/abs13: Verweise in anderen Gesetzen.
* @nicht-modelliert art34@NOR12160182/abs14: Verweise auf andere Gesetze.
* @nicht-modelliert art34@NOR12160182/abs15: Verordnungen vor dem Inkrafttreten.
* @nicht-modelliert art8@NOR12160295/abs1: Inkrafttreten, gerechnet in `GmbHG.Uebergang1994`.
* @nicht-modelliert art8@NOR12160295/abs2: Inkrafttreten, gerechnet in `GmbHG.Uebergang1994`.
* @nicht-modelliert art8@NOR12160295/abs4: Zwangsausgleich in laufenden Konkursen, gerechnet in `GmbHG.Uebergang1994`.
* @nicht-modelliert art8@NOR12160295/abs5: Geschäftsjahre, gerechnet in `GmbHG.Uebergang1994`.
* @nicht-modelliert art4@NOR12160292/abs1: Inkrafttreten am 1. Jänner 1995, für Art II am 1. Jänner 1994. Art II ändert nicht die KO.
* @nicht-modelliert art4@NOR12160292/abs4/satz2: § 142 Z 1 KO entfällt, nach dem das Gericht einen Zwangsausgleich zurückweisen konnte, wenn der Schuldner in den letzten fünf Jahren schon in Konkurs war.
* @nicht-modelliert art8@NOR12160295/abs6: Gerichtsgebühren, als Verweis gerechnet in `GmbHG.Uebergang1994` (`ggg31a8_94`).
* @nicht-modelliert art8@NOR12160295/abs7: Gerichtsgebühren, Stichtag gerechnet in `GmbHG.Uebergang1994`.
* @nicht-modelliert art12@NOR12160333/t1: nur Anmerkungen des RIS.
* @nicht-modelliert art12@NOR12160333/abs6/satz3: nur eine Anmerkung des RIS.
* @nicht-modelliert art96@NOR40021816/z1: Inkrafttreten am 1. Jänner 2002.
* @nicht-modelliert art6@NOR40030244/abs1: Inkrafttreten am 1. Juli 2002.
* @nicht-modelliert art6p1@NOR40041896/abs1: Inkrafttreten am 1. Juli 2003.
* @nicht-modelliert art6p2@NOR40041897/t1, art6p2@NOR40041897/z1, art6p2@NOR40041897/z2: Hinweis auf die Richtlinien 2001/17/EG und 2001/24/EG.
* @nicht-modelliert art6@NOR40045690/abs1: Inkrafttreten am 1. Jänner 2004.
* @nicht-modelliert art6@NOR40045690/abs7: Reorganisationsverfahren (URG).
* @nicht-modelliert art18p1@NOR40109635/t1: Bezeichnungen gelten für beide Geschlechter.
* @nicht-modelliert art18p4@NOR40109636/t1: Ehepakte vor 2010, gerechnet in `ABGB.UebergangAnknuepfung`.
* @nicht-modelliert art1@NOR40166919/t1, art1@NOR40166919/z1, art1@NOR40166919/z2, art1@NOR40166919/s1: Hinweis auf die Richtlinien 2014/59/EU und 2014/65/EU.
* @nicht-modelliert art1@NOR40168782/t1: Hinweis auf die Richtlinie 2009/138/EG.
* @nicht-modelliert art15@NOR40181498/t1: Hinweis auf die Richtlinie 2014/56/EU.
* @nicht-modelliert art1@NOR40194650/t1, art1@NOR40194650/z1, art1@NOR40194650/z2, art1@NOR40194650/z3: Hinweis auf Richtlinien und Verordnungen über Finanzmärkte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsartikel zur Konkursordnung (BGBl. Nr. 370/1982 bis BGBl. I Nr. 75/2009), Anlage 1, Umsetzungshinweise, OGH RS0097912, RS0116253, RS0110969, 8 Ob 342/98x, 8 Ob 231/98y | `ko_stichtage`, `ko_wiederaufnahme`, `ko_wiederaufnahme_heute`, `ko_wiederaufnahme_luecke`, `ko_anschlusskonkurs`, `ko_banken_gleich`, `ko_novelle1994_gleich`, `ko_ab_2000`, `ko_finanzprokuratur`, `ko_ereignisse`, `ko_strafbestimmungen`, `ko_eigenkapitalersatz`, `ko_alter_privatkonkurs`, `ko_privatkonkurs_eine_antwort`, `ko_privatkonkurs_wiederaufnahme`, `ko_frueherer_konkurs`, `ko_bekanntmachung`, `ko_insolvenzdatei_gleich`

namespace AustrianLawLean.IO.KonkursordnungUebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.InsolvenzUebergang (Neuerung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Neuerungen, bei denen der Tag der Eröffnung zählt -/

/-- Eine Änderung der Konkursordnung, für die es auf den Tag der Eröffnung ankommt. -/
inductive Novelle where
  /-- § 169 KO, BGBl. Nr. 343/1989. -/
  | p169von1989
  /-- Exekutionsordnungs-Novelle, Art XXVI Z 2 bis 5, BGBl. Nr. 628/1991. -/
  | exekution1992
  /-- § 25 KO und andere, BGBl. Nr. 153/1994: nur Art I Z 1, 2, 3 lit a, 4 und 5 und Art II. Für Art I Z 3 lit b und Z 6 nennt Art VIII nur den 1. Jänner 1995. -/
  | novelle1994
  /-- Privatkonkurs, BGBl. Nr. 974/1993. Was in alten Konkursen trotzdem gilt (Art IV Abs 3), rechnet `Privatregel.imKonkurs`. -/
  | privatkonkurs1995
  /-- BGBl. I Nr. 114/1997, ohne §§ 173a und 191 KO (`SpaeteRegel`). -/
  | novelle1997
  /-- BGBl. I Nr. 73/1999, ohne § 75 Abs 1, §§ 76, 114a Abs 3, 114b Abs 2, 139 Abs 2, 152 Abs 2 und 168 KO (`SpaeteRegel`). -/
  | novelle1999
  /-- § 169 Abs 1 KO, BGBl. I Nr. 98/2001. -/
  | p169von2002
  /-- §§ 74, 75, 79 bis 80b, 113a, 183, 185, 186 und 207 KO, BGBl. I Nr. 75/2002. -/
  | novelle2002
  /-- Verfahren mit Auslandsbezug, §§ 221 bis 251 KO und andere, BGBl. I Nr. 36/2003. -/
  | ausland2003
  /-- §§ 221 bis 251 KO bei Versicherungen. -/
  | versicherung2003
  /-- §§ 221 bis 251 KO bei Kreditinstituten. -/
  | bank2004
  /-- BGBl. I Nr. 92/2003. -/
  | novelle2004
  /-- §§ 8a, 107 Abs 2 und 220a KO, BGBl. I Nr. 8/2006. -/
  | novelle2006
  deriving DecidableEq, Repr

/-- Letzter Tag, an dem ein Konkurs noch nach der alten Fassung eröffnet wurde.
    * @key art41@NOR12160181/z14/satz1
    * @key art34@NOR12160182/abs11/satz1
    * @key art8@NOR12160295/abs3/satz1
    * @key art4@NOR12160292/abs2
    * @key art12@NOR12160333/abs6/satz1
    * @key art4@NOR12160380/abs1/satz1-2
    * @key art96@NOR40021816/z23
    * @key art6@NOR40030244/abs3/satz1
    * @key art6p1@NOR40041896/abs2
    * @key art6p1@NOR40041896/abs3
    * @key art6p1@NOR40041896/abs4
    * @key art6@NOR40045690/abs2/satz1
    * @key art11p2@NOR40073792/t1/satz1 -/
def Novelle.letzterAlterTag : Novelle → Datum
  | .p169von1989 => ⟨1989, 7, 31⟩
  | .exekution1992 => ⟨1992, 2, 29⟩
  | .novelle1994 => ⟨1994, 2, 28⟩
  | .privatkonkurs1995 => ⟨1994, 12, 31⟩
  | .novelle1997 => ⟨1997, 9, 30⟩
  | .novelle1999 => ⟨1999, 4, 30⟩
  | .p169von2002 => ⟨2001, 12, 31⟩
  | .novelle2002 => ⟨2002, 6, 30⟩
  | .ausland2003 => ⟨2003, 6, 30⟩
  | .versicherung2003 => ⟨2003, 4, 18⟩
  | .bank2004 => ⟨2004, 5, 4⟩
  | .novelle2004 => ⟨2003, 12, 31⟩
  | .novelle2006 => ⟨2006, 2, 28⟩

/-- Sagt das Gesetz, dass bei einer Wiederaufnahme der Tag des Wiederaufnahmebeschlusses zählt?
    * @key art41@NOR12160181/z14/satz2
    * @key art8@NOR12160295/abs3/satz2
    * @key art12@NOR12160333/abs6/satz2
    * @key art4@NOR12160380/abs1/satz3
    * @key art6@NOR40030244/abs3/satz2
    * @key art6@NOR40045690/abs2/satz2
    * @key art11p2@NOR40073792/t1/satz2 -/
def Novelle.wiederaufnahmeGenannt : Novelle → Bool
  | .p169von1989 | .novelle1994 | .novelle1997 | .novelle1999 | .novelle2002 | .novelle2004 | .novelle2006 => true
  | .exekution1992 | .privatkonkurs1995 | .p169von2002 | .ausland2003 | .versicherung2003 | .bank2004 => false

/-- Steht beim Stichtag die Klammer „(Konkurs, Anschlußkonkurs, Ausgleichsverfahren)“? Dann gilt RS0116253: Es zählt der Tag des Ausgleichs.
    * @key art12@NOR12160333/abs6/satz1
    * @key art4@NOR12160380/abs1/satz2
    * @key art6@NOR40030244/abs3/satz1
    * @key art6@NOR40045690/abs2/satz1 -/
def Novelle.nenntAusgleich : Novelle → Bool
  | .novelle1997 | .novelle1999 | .novelle2002 | .novelle2004 => true
  | .p169von1989 | .exekution1992 | .novelle1994 | .privatkonkurs1995 | .p169von2002 | .ausland2003 | .versicherung2003 | .bank2004 | .novelle2006 => false

/-- Ein Konkursverfahren. -/
structure Konkurs where
  /-- Tag der Eröffnung. -/
  eroeffnet : Datum
  /-- Tag des Wiederaufnahmebeschlusses (§ 158 Abs 2). -/
  wiederaufnahme : Option Datum
  /-- Der Konkurs wurde von Amts wegen an ein Ausgleichsverfahren angeschlossen: Tag, an dem dieses eröffnet wurde. -/
  ausgleich : Option Datum
  deriving DecidableEq, Repr

/-- Passen die Tage zusammen? Die Wiederaufnahme kommt nach der Eröffnung, der Ausgleich davor. -/
def Konkurs.moeglich (k : Konkurs) : Bool :=
  k.wiederaufnahme.all (Datum.lt k.eroeffnet) && k.ausgleich.all (Datum.lt · k.eroeffnet)

/-- Gilt die Neuerung, wenn man nur Eröffnung und Ausgleich ansieht? RS0116253 für 1997 und die Novellen mit demselben Wortlaut; für die anderen nicht geklärt. -/
def Novelle.beiEroeffnung (n : Novelle) (k : Konkurs) : Ausgang :=
  if Datum.lt n.letzterAlterTag k.eroeffnet then
    match k.ausgleich with
    | none => .besteht
    | some a => if Datum.lt n.letzterAlterTag a then .besteht else if n.nenntAusgleich then .ausgeschlossen else .offen
  else .ausgeschlossen

/-- Gilt die Neuerung in diesem Konkurs? `none`: Die Tage passen nicht zusammen.
    Nennt das Gesetz die Wiederaufnahme, zählt nur ihr Tag. Schweigt es, bleibt ein alter Konkurs, der später wieder aufgenommen wurde, `offen`. -/
def Novelle.anwendbar (n : Novelle) (k : Konkurs) : Option Ausgang :=
  if !k.moeglich then none else some <|
  match k.wiederaufnahme with
  | none => n.beiEroeffnung k
  | some w =>
    if n.wiederaufnahmeGenannt then (if Datum.lt n.letzterAlterTag w then .besteht else .ausgeschlossen)
    else if n.beiEroeffnung k = .ausgeschlossen && Datum.lt n.letzterAlterTag w then .offen
    else n.beiEroeffnung k

/-- Alle Neuerungen der Liste. -/
def novellen : List Novelle :=
  [.p169von1989, .exekution1992, .novelle1994, .privatkonkurs1995, .novelle1997, .novelle1999, .p169von2002, .novelle2002, .ausland2003, .versicherung2003, .bank2004, .novelle2004, .novelle2006]

/-- Die Liste ist vollständig. -/
theorem ko_novellen_vollstaendig (n : Novelle) : n ∈ novellen := by
  cases n <;> decide

/-- Letzter Tag nach altem und erster nach neuem Recht, für jede Neuerung. -/
theorem ko_stichtage :
    [Novelle.p169von1989.anwendbar ⟨⟨1989, 7, 31⟩, none, none⟩, Novelle.exekution1992.anwendbar ⟨⟨1992, 2, 29⟩, none, none⟩, Novelle.novelle1994.anwendbar ⟨⟨1994, 2, 28⟩, none, none⟩, Novelle.privatkonkurs1995.anwendbar ⟨⟨1994, 12, 31⟩, none, none⟩, Novelle.novelle1997.anwendbar ⟨⟨1997, 9, 30⟩, none, none⟩, Novelle.novelle1999.anwendbar ⟨⟨1999, 4, 30⟩, none, none⟩, Novelle.p169von2002.anwendbar ⟨⟨2001, 12, 31⟩, none, none⟩, Novelle.novelle2002.anwendbar ⟨⟨2002, 6, 30⟩, none, none⟩, Novelle.ausland2003.anwendbar ⟨⟨2003, 6, 30⟩, none, none⟩, Novelle.versicherung2003.anwendbar ⟨⟨2003, 4, 18⟩, none, none⟩, Novelle.bank2004.anwendbar ⟨⟨2004, 5, 4⟩, none, none⟩, Novelle.novelle2004.anwendbar ⟨⟨2003, 12, 31⟩, none, none⟩, Novelle.novelle2006.anwendbar ⟨⟨2006, 2, 28⟩, none, none⟩] = List.replicate 13 (some .ausgeschlossen) ∧
    [Novelle.p169von1989.anwendbar ⟨⟨1989, 8, 1⟩, none, none⟩, Novelle.exekution1992.anwendbar ⟨⟨1992, 3, 1⟩, none, none⟩, Novelle.novelle1994.anwendbar ⟨⟨1994, 3, 1⟩, none, none⟩, Novelle.privatkonkurs1995.anwendbar ⟨⟨1995, 1, 1⟩, none, none⟩, Novelle.novelle1997.anwendbar ⟨⟨1997, 10, 1⟩, none, none⟩, Novelle.novelle1999.anwendbar ⟨⟨1999, 5, 1⟩, none, none⟩, Novelle.p169von2002.anwendbar ⟨⟨2002, 1, 1⟩, none, none⟩, Novelle.novelle2002.anwendbar ⟨⟨2002, 7, 1⟩, none, none⟩, Novelle.ausland2003.anwendbar ⟨⟨2003, 7, 1⟩, none, none⟩, Novelle.versicherung2003.anwendbar ⟨⟨2003, 4, 19⟩, none, none⟩, Novelle.bank2004.anwendbar ⟨⟨2004, 5, 5⟩, none, none⟩, Novelle.novelle2004.anwendbar ⟨⟨2004, 1, 1⟩, none, none⟩, Novelle.novelle2006.anwendbar ⟨⟨2006, 3, 1⟩, none, none⟩] = List.replicate 13 (some .besteht) := by
  decide

/-- Konkurs von 2001, wieder aufgenommen am 28. Februar oder am 1. März 2006: Nur im zweiten Fall gilt die Novelle von 2006. Eine Wiederaufnahme vor der Eröffnung oder am selben Tag gibt es nicht. -/
theorem ko_wiederaufnahme :
    let k (w : Datum) : Konkurs := ⟨⟨2001, 5, 7⟩, some w, none⟩
    Novelle.novelle2006.anwendbar (k ⟨2006, 2, 28⟩) = some .ausgeschlossen ∧ Novelle.novelle2006.anwendbar (k ⟨2006, 3, 1⟩) = some .besteht ∧ Novelle.novelle2006.anwendbar (k ⟨2001, 5, 7⟩) = none ∧ Novelle.novelle2006.anwendbar (k ⟨2000, 5, 7⟩) = none := by
  decide

/-- Ein Konkurs von 1990 wird 2027 wieder aufgenommen: Jede Neuerung, die auf die Wiederaufnahme abstellt, gilt, auch die Reformen von 2010 und 2017. -/
theorem ko_wiederaufnahme_heute :
    novellen.all (fun n => n.anwendbar ⟨⟨1990, 3, 5⟩, some ⟨2027, 3, 1⟩, none⟩ = some (if n.wiederaufnahmeGenannt then .besteht else .offen)) = true ∧
    Neuerung.reform2010.gilt ⟨2027, 3, 1⟩ = true ∧ Neuerung.reform2017.gilt ⟨2027, 3, 1⟩ = true := by
  decide

/-- Privatkonkurs-Novelle und Wiederaufnahme: Konkurs von 1993, wieder aufgenommen 1996: nicht geklärt. Wieder aufgenommen am 31. Dezember 1994: altes Recht. War der Konkurs von 1995, gilt sie ohnehin. -/
theorem ko_wiederaufnahme_luecke :
    let n := Novelle.privatkonkurs1995
    n.anwendbar ⟨⟨1993, 4, 1⟩, some ⟨1996, 4, 1⟩, none⟩ = some .offen ∧ n.anwendbar ⟨⟨1993, 4, 1⟩, some ⟨1994, 12, 31⟩, none⟩ = some .ausgeschlossen ∧ n.anwendbar ⟨⟨1995, 4, 3⟩, some ⟨1996, 4, 1⟩, none⟩ = some .besteht ∧ novellen.filter (fun n => !n.wiederaufnahmeGenannt) = [.exekution1992, .privatkonkurs1995, .p169von2002, .ausland2003, .versicherung2003, .bank2004] := by
  decide

/-- Der Fall des OGH von 2002: Ausgleich am 4. Juni 1997, Konkurs am 4. Februar 1998, die Novelle von 1997 gilt nicht. Ebenso bei den Novellen von 1999, Juli 2002 und 2004; bei den anderen neun ist es nicht geklärt. Liegt auch der Ausgleich nach dem Stichtag, gilt die Neuerung. Wird der Konkurs wieder aufgenommen, zählt dieser Tag. -/
theorem ko_anschlusskonkurs :
    Novelle.novelle1997.anwendbar ⟨⟨1998, 2, 4⟩, none, some ⟨1997, 6, 4⟩⟩ = some .ausgeschlossen ∧ Novelle.novelle1994.anwendbar ⟨⟨1994, 4, 5⟩, none, some ⟨1994, 1, 10⟩⟩ = some .offen ∧ Novelle.novelle1997.anwendbar ⟨⟨1998, 2, 4⟩, none, some ⟨1997, 9, 30⟩⟩ = some .ausgeschlossen ∧ Novelle.novelle1997.anwendbar ⟨⟨1998, 2, 4⟩, none, some ⟨1997, 10, 1⟩⟩ = some .besteht ∧
    Novelle.novelle1997.anwendbar ⟨⟨1998, 2, 4⟩, some ⟨2001, 3, 5⟩, some ⟨1997, 6, 4⟩⟩ = some .besteht ∧ Novelle.novelle1997.anwendbar ⟨⟨1998, 2, 4⟩, none, some ⟨1998, 2, 4⟩⟩ = none ∧ Novelle.ausland2003.anwendbar ⟨⟨2003, 8, 1⟩, some ⟨2005, 3, 1⟩, some ⟨2003, 6, 2⟩⟩ = some .offen ∧
    novellen.filter (fun n => n.anwendbar ⟨⟨2010, 1, 4⟩, none, some ⟨1980, 1, 2⟩⟩ = some .ausgeschlossen) = [.novelle1997, .novelle1999, .novelle2002, .novelle2004] ∧ novellen.countP (fun n => n.anwendbar ⟨⟨2010, 1, 4⟩, none, some ⟨1980, 1, 2⟩⟩ = some .offen) = 9 := by
  decide

/-- Banken und Versicherungen: dieselben Stichtage wie in `IO.InsolvenzBanken`. -/
theorem ko_banken_gleich :
    [(⟨2003, 4, 18⟩ : Datum), ⟨2003, 4, 19⟩, ⟨2004, 5, 4⟩, ⟨2004, 5, 5⟩].all (fun d =>
      (InsolvenzBanken.gilt .versicherung d d d).isSome = (Novelle.versicherung2003.anwendbar ⟨d, none, none⟩ = some .besteht) ∧
      (InsolvenzBanken.gilt .bank d d d).isSome = (Novelle.bank2004.anwendbar ⟨d, none, none⟩ = some .besteht)) = true := by
  decide

/-- Novelle von 1994, nur Art I Z 4: Ohne Ausgleich und ohne Wiederaufnahme kommt an jedem Tag dasselbe heraus wie in `GmbHG.Uebergang1994` mit der Lesart „nur spätere Verfahren“. Mit der wörtlichen Lesart und nach einem Ausgleich antworten die Module verschieden. -/
theorem ko_novelle1994_gleich (e : ZPO.UebergangRegel.KalenderTag) :
    GmbHG.Uebergang1994.verfahren8_94 .nurSpaetere .art1Z4 e none = Novelle.novelle1994.anwendbar ⟨e.val, none, none⟩ := by
  rfl

/-! ## Regeln, die erst ab einem späteren Tag gelten (1997 und 1999) -/

/-- Regeln einer Novelle mit eigenem Tag des Inkrafttretens. -/
inductive SpaeteRegel where
  /-- § 75 Abs 1, §§ 76, 114a Abs 3, 114b Abs 2, 139 Abs 2, 152 Abs 2 und 168 KO, BGBl. I Nr. 73/1999. -/
  | verstaendigung2000
  /-- Entfall der Zustellung an die Finanzprokuratur im Privatkonkurs, BGBl. I Nr. 73/1999. -/
  | finanzprokuratur1999
  /-- §§ 173a und 191 KO, BGBl. I Nr. 114/1997. -/
  | insolvenzdatei2000
  deriving DecidableEq, Repr

/-- Zu welcher Novelle gehört die Regel? -/
def SpaeteRegel.novelle : SpaeteRegel → Novelle
  | .verstaendigung2000 | .finanzprokuratur1999 => .novelle1999
  | .insolvenzdatei2000 => .novelle1997

/-- Erster Tag, an dem die Regel in Kraft ist.
    * @key art4@NOR12160380/abs2/satz1
    * @key art4@NOR12160380/abs2/satz2
    * @key art12@NOR12160333/abs5/satz1 -/
def SpaeteRegel.inKraftAb : SpaeteRegel → Datum
  | .verstaendigung2000 | .insolvenzdatei2000 => ⟨2000, 1, 1⟩
  | .finanzprokuratur1999 => ⟨1999, 5, 1⟩

/-- Der Konkurs, wie er an diesem Tag war: Eine spätere Wiederaufnahme zählt noch nicht. -/
def Konkurs.am (k : Konkurs) (tag : Datum) : Konkurs := { k with wiederaufnahme := k.wiederaufnahme.filter (Datum.le · tag) }

/-- Gilt die Regel in diesem Konkurs an diesem Tag? Sie muss in Kraft sein, und die Novelle muss für den Konkurs gelten. Für §§ 173a und 191 KO in älteren Konkursen: `offen`, siehe `## Auslegung`. `none`: Die Tage passen nicht zusammen. -/
def SpaeteRegel.gilt (r : SpaeteRegel) (k : Konkurs) (tag : Datum) : Option Ausgang :=
  if !k.moeglich || Datum.lt tag k.eroeffnet then none
  else if Datum.lt tag r.inKraftAb then some .ausgeschlossen
  else (r.novelle.anwendbar (k.am tag)).map fun a => if r = .insolvenzdatei2000 && a = .ausgeschlossen then .offen else a

/-- Konkurs vom 1. Juni 1999: Die Regeln über Verständigungen gelten ab 1. Jänner 2000. Ein Konkurs vom 30. April 1999 fällt auch danach nicht darunter, außer er wird wieder aufgenommen. § 173a gilt in einem Konkurs von 1998 ab 2000, in einem älteren ist es nicht geklärt. -/
theorem ko_ab_2000 :
    let v := SpaeteRegel.verstaendigung2000
    let d := SpaeteRegel.insolvenzdatei2000
    let neu : Konkurs := ⟨⟨1999, 6, 1⟩, none, none⟩
    let alt : Konkurs := ⟨⟨1999, 4, 30⟩, some ⟨2001, 3, 1⟩, none⟩
    v.gilt neu ⟨1999, 12, 31⟩ = some .ausgeschlossen ∧ v.gilt neu ⟨2000, 1, 1⟩ = some .besteht ∧ v.gilt alt ⟨2000, 1, 1⟩ = some .ausgeschlossen ∧ v.gilt alt ⟨2001, 2, 28⟩ = some .ausgeschlossen ∧ v.gilt alt ⟨2001, 3, 1⟩ = some .besteht ∧
    v.gilt neu ⟨1999, 5, 31⟩ = none ∧ v.gilt neu ⟨1999, 6, 1⟩ = some .ausgeschlossen ∧ v.gilt ⟨⟨1999, 6, 1⟩, some ⟨1999, 6, 1⟩, none⟩ ⟨2000, 1, 1⟩ = none ∧ v.gilt ⟨⟨2000, 2, 1⟩, none, none⟩ ⟨2000, 2, 1⟩ = some .besteht ∧
    d.gilt ⟨⟨1997, 10, 1⟩, none, none⟩ ⟨1999, 12, 31⟩ = some .ausgeschlossen ∧ d.gilt ⟨⟨1997, 10, 1⟩, none, none⟩ ⟨2000, 1, 1⟩ = some .besteht ∧ d.gilt ⟨⟨1997, 9, 30⟩, none, none⟩ ⟨2000, 1, 1⟩ = some .offen ∧ d.gilt ⟨⟨1997, 9, 30⟩, none, none⟩ ⟨1999, 12, 31⟩ = some .ausgeschlossen := by
  decide

/-- Art IV Abs 2 BGBl. I Nr. 73/1999: Entfällt die Zustellung an die Finanzprokuratur schon? Im Privatkonkurs früher als sonst.
    * @key art4@NOR12160380/abs2/satz2 -/
def finanzprokuraturEntfaellt (k : Konkurs) (privatkonkurs : Bool) (tag : Datum) : Option Ausgang :=
  (if privatkonkurs then SpaeteRegel.finanzprokuratur1999 else .verstaendigung2000).gilt k tag

/-- Im Privatkonkurs ab 1. Mai 1999, sonst ab 1. Jänner 2000. In einem Konkurs vom 30. April 1999 bleibt es bei der Zustellung. -/
theorem ko_finanzprokuratur :
    let mai : Konkurs := ⟨⟨1999, 5, 1⟩, none, none⟩
    let april : Konkurs := ⟨⟨1999, 4, 30⟩, none, none⟩
    finanzprokuraturEntfaellt mai true ⟨1999, 5, 1⟩ = some .besteht ∧ finanzprokuraturEntfaellt april true ⟨1999, 4, 30⟩ = some .ausgeschlossen ∧ finanzprokuraturEntfaellt april true ⟨1999, 5, 1⟩ = some .ausgeschlossen ∧ finanzprokuraturEntfaellt mai false ⟨1999, 12, 31⟩ = some .ausgeschlossen ∧ finanzprokuraturEntfaellt mai false ⟨2000, 1, 1⟩ = some .besteht ∧
    SpaeteRegel.finanzprokuratur1999.inKraftAb = ⟨1999, 5, 1⟩ := by
  decide

/-! ## Neuerungen, bei denen ein anderer Tag zählt -/

/-- Eine Änderung, für die nicht die Eröffnung zählt. In Klammern steht der Tag, auf den es ankommt. -/
inductive Einzelregel where
  /-- § 116 KO, 1989 (Beschluss). -/
  | genehmigung1989
  /-- Art XXVI Z 1 BGBl. Nr. 628/1991 (Der Konkurs wurde mangels Vermögens nicht eröffnet). -/
  | abweisung1992
  /-- §§ 111, 178 und 179 KO, 1995 (Klage eingelangt). -/
  | klage1995
  /-- § 138 Abs 4 KO, 2002 (Entscheidung erster Instanz). -/
  | nachverteilung2002
  /-- §§ 82, 82a, 82d und 191 KO: Lohn des Masseverwalters, 2002 (Bestellung). -/
  | verwalterlohn2002
  /-- § 72a KO, 2002 (Konkursantrag eingelangt). -/
  | konkursantrag2002
  /-- § 116 KO, 2002 (Abschluss des Geschäfts). -/
  | geschaeft2002
  /-- § 204 KO: Lohn des Treuhänders, 2002 (Tag der Arbeit). -/
  | treuhaender2002
  /-- § 71b KO, Juli 2002 (Beschluss über die Abweisung). -/
  | abweisung2002
  /-- §§ 83 und 116 bis 118 KO, Juli 2002 (Geschäft kommt zustande). -/
  | geschaeftJuli2002
  /-- § 122 KO, Juli 2002 (Entscheidung über die Rechnung). -/
  | rechnung2002
  /-- § 125 KO, Juli 2002 (Beschluss erster Instanz). -/
  | entlohnung2002
  /-- § 130 KO, Juli 2002 (Bekanntmachung des Verteilungsentwurfs). -/
  | verteilung2002
  /-- § 147 KO, Juli 2002 (Annahme des Ausgleichsantrags). -/
  | annahme2002
  /-- § 152 KO, Juli 2002 (Entscheidung über die Bestätigung). -/
  | bestaetigung2002
  /-- § 197 KO, Juli 2002 (Exekutionsantrag eingelangt). -/
  | exekution2002
  /-- §§ 201 und 202 KO, Juli 2002 (Einleitung der Abschöpfung). -/
  | abschoepfung2002
  /-- § 204 KO, Juli 2002 (Tag der Arbeit). -/
  | treuhaenderJuli2002
  /-- § 26a KO: Leihe durch Gesellschafter, 2004 (Tag der Leistung). -/
  | leistung2004
  /-- § 32 Abs 2 KO: Anfechtung, 2004 (Rechtshandlung). „nach dem In-Kraft-Treten“ liest das Modell mit dem 1. Jänner 2004. -/
  | anfechtung2004
  /-- §§ 67 und 70 KO, 2004 (Antrag auf Eröffnung eingelangt). -/
  | konkursantrag2004
  /-- § 32 Abs 2 KO: Anfechtung, 2006 (Rechtshandlung). -/
  | anfechtung2006
  /-- § 43 Abs 2, §§ 60, 145 Abs 1 und 2, 145a, 150 Abs 1, 152a, 152b, 155, 157 Abs 1 und 2, 157a Abs 1, 157d und 157g KO, 2006 (Ausgleichsantrag eingelangt). -/
  | ausgleich2006
  /-- §§ 125 und 127 KO, 2006 (Bekanntmachung der Tagsatzung über die Schlussrechnung). -/
  | schlussrechnung2006
  /-- § 196 KO, 2006 (Antrag auf Zahlungsplan eingelangt). -/
  | zahlungsplan2006
  /-- § 200 KO, 2006 (Antrag auf Abschöpfung eingelangt). -/
  | abschoepfung2006
  /-- § 204 KO, 2006 (Tag der Arbeit). -/
  | treuhaender2006
  /-- § 213 KO, 2006 (Entscheidung über die Restschuldbefreiung). -/
  | restschuld2006
  deriving DecidableEq, Repr

/-- Letzter Tag, an dem ein solches Ereignis noch unter das alte Recht fiel.
    * @key art41@NOR12160181/z8
    * @key art34@NOR12160182/abs11/satz2-3
    * @key art10p2@NOR12160305/t1, art10p2@NOR12160305/z1
    * @key art96@NOR40021816/z5
    * @key art96@NOR40021816/z8
    * @key art96@NOR40021816/z21
    * @key art96@NOR40021816/z22
    * @key art96@NOR40021816/z24
    * @key art6@NOR40030244/abs4-13
    * @key art6@NOR40045690/abs4
    * @key art6@NOR40045690/abs5
    * @key art6@NOR40045690/abs6
    * @key art11p3@NOR40073793/t1
    * @key art11p4@NOR40073795/t1
    * @key art11p5@NOR40073796/t1
    * @key art11p6@NOR40073797/t1
    * @key art11p7@NOR40073798/t1
    * @key art11p8@NOR40073799/t1
    * @key art11p9@NOR40073800/t1 -/
def Einzelregel.letzterAlterTag : Einzelregel → Datum
  | .genehmigung1989 => ⟨1989, 7, 31⟩
  | .abweisung1992 => ⟨1992, 2, 29⟩
  | .klage1995 => ⟨1994, 12, 31⟩
  | .nachverteilung2002 | .verwalterlohn2002 | .konkursantrag2002 | .geschaeft2002 | .treuhaender2002 => ⟨2001, 12, 31⟩
  | .abweisung2002 | .geschaeftJuli2002 | .rechnung2002 | .entlohnung2002 | .verteilung2002 | .annahme2002 | .bestaetigung2002 | .exekution2002 | .abschoepfung2002 | .treuhaenderJuli2002 => ⟨2002, 6, 30⟩
  | .leistung2004 | .anfechtung2004 | .konkursantrag2004 => ⟨2003, 12, 31⟩
  | .anfechtung2006 | .ausgleich2006 | .schlussrechnung2006 | .zahlungsplan2006 | .abschoepfung2006 | .treuhaender2006 | .restschuld2006 => ⟨2006, 2, 28⟩

/-- Gilt die Neuerung, wenn das Ereignis an diesem Tag war? -/
def Einzelregel.gilt (r : Einzelregel) (tag : Datum) : Bool := Datum.lt r.letzterAlterTag tag

/-- Für jede Regel der letzte alte und der erste neue Tag. -/
theorem ko_ereignisse :
    let am (d : Datum) (l : List Einzelregel) := l.map (·.gilt d)
    let j02 : List Einzelregel := [.nachverteilung2002, .verwalterlohn2002, .konkursantrag2002, .geschaeft2002, .treuhaender2002]
    let s02 : List Einzelregel := [.abweisung2002, .geschaeftJuli2002, .rechnung2002, .entlohnung2002, .verteilung2002, .annahme2002, .bestaetigung2002, .exekution2002, .abschoepfung2002, .treuhaenderJuli2002]
    let j04 : List Einzelregel := [.leistung2004, .anfechtung2004, .konkursantrag2004]
    let m06 : List Einzelregel := [.anfechtung2006, .ausgleich2006, .schlussrechnung2006, .zahlungsplan2006, .abschoepfung2006, .treuhaender2006, .restschuld2006]
    am ⟨1989, 7, 31⟩ [.genehmigung1989] = [false] ∧ am ⟨1989, 8, 1⟩ [.genehmigung1989] = [true] ∧ am ⟨1992, 2, 29⟩ [.abweisung1992] = [false] ∧ am ⟨1992, 3, 1⟩ [.abweisung1992] = [true] ∧ am ⟨1994, 12, 31⟩ [.klage1995] = [false] ∧ am ⟨1995, 1, 1⟩ [.klage1995] = [true] ∧
    am ⟨2001, 12, 31⟩ j02 = List.replicate 5 false ∧ am ⟨2002, 1, 1⟩ j02 = List.replicate 5 true ∧ am ⟨2002, 6, 30⟩ s02 = List.replicate 10 false ∧ am ⟨2002, 7, 1⟩ s02 = List.replicate 10 true ∧
    am ⟨2003, 12, 31⟩ j04 = List.replicate 3 false ∧ am ⟨2004, 1, 1⟩ j04 = List.replicate 3 true ∧ am ⟨2006, 2, 28⟩ m06 = List.replicate 7 false ∧ am ⟨2006, 3, 1⟩ m06 = List.replicate 7 true := by
  decide

/-! ## Strafbestimmungen gegen Sozialbetrug (2005) -/

/-- Art VI BGBl. I Nr. 152/2004: dieselbe Regel wie 2009 in `ABGB.UebergangAnknuepfung`, hier ab 1. März 2005. Zählt der Tag des Urteils erster Instanz? `aufgehoben`: Grund, aus dem es aufgehoben wurde.
    * @key art6@NOR40059873/t1 -/
def strafbestimmungen2005 (urteil : Option Datum) (aufgehoben : Option ABGB.UebergangAnknuepfung.Aufhebungsgrund) : ABGB.UebergangAnknuepfung.Anwendung :=
  ABGB.UebergangAnknuepfung.strafurteil2009 ⟨2005, 3, 1⟩ urteil aufgehoben

/-- Urteil vom 28. Februar 2005: Die neuen Strafbestimmungen gelten nicht. Ab 1. März sagt der Artikel nichts. Wird ein altes Urteil nach einer Berufung aufgehoben, entscheidet das Strafgesetzbuch. -/
theorem ko_strafbestimmungen :
    strafbestimmungen2005 (some ⟨2005, 2, 28⟩) none = .neuGiltNicht ∧ strafbestimmungen2005 (some ⟨2005, 3, 1⟩) none = .ungeregelt ∧ strafbestimmungen2005 (some ⟨2005, 2, 28⟩) (some .berufung) = .verweisAnderesGesetz ∧ strafbestimmungen2005 none none = .ungeregelt := by
  decide

/-! ## Eigenkapitalersatz (§ 12b KO, 2004) -/

/-- Art VI Abs 3 BGBl. I Nr. 92/2003: Gilt § 12b KO für diese Leistung? `altesRecht`: Die Leistung war schon nach den alten Regeln Ersatz für Eigenkapital; nur bei Leistungen vor 2004 wichtig.
    * @key art6@NOR40045690/abs3 -/
def eigenkapitalersatz (k : Konkurs) (leistung : Datum) (altesRecht : Wertung) : Option Ausgang :=
  (Novelle.novelle2004.anwendbar k).map fun a =>
    if Einzelregel.leistung2004.gilt leistung || altesRecht = .ja then a
    else if altesRecht = .offen && a ≠ .ausgeschlossen then .offen
    else .ausgeschlossen

/-- Konkurs von 2005: Für ein Darlehen von 2003 zählt, ob es nach altem Recht schon Eigenkapital ersetzte; für eines vom 1. Jänner 2004 nicht. In einem Konkurs von 2003 gilt § 12b nicht. -/
theorem ko_eigenkapitalersatz :
    let k : Konkurs := ⟨⟨2005, 4, 4⟩, none, none⟩
    let alt : Konkurs := ⟨⟨2003, 12, 31⟩, none, none⟩
    eigenkapitalersatz k ⟨2003, 12, 31⟩ .ja = some .besteht ∧ eigenkapitalersatz k ⟨2003, 12, 31⟩ .nein = some .ausgeschlossen ∧ eigenkapitalersatz k ⟨2003, 12, 31⟩ .offen = some .offen ∧ eigenkapitalersatz k ⟨2004, 1, 1⟩ .nein = some .besteht ∧ eigenkapitalersatz alt ⟨2003, 5, 5⟩ .ja = some .ausgeschlossen ∧ eigenkapitalersatz alt ⟨2003, 5, 5⟩ .offen = some .ausgeschlossen := by
  decide

/-! ## Privatkonkurs in alten Verfahren (1995) -/

/-- Eine Regel der Privatkonkurs-Novelle von 1993. -/
inductive Privatregel where
  /-- Zahlungsplan und Abschöpfung beantragen, §§ 199 bis 216 KO. -/
  | schuldenbefreiung
  /-- Die Regeln über den Inhalt des Zahlungsplans, §§ 193 bis 198 KO. -/
  | zahlungsplan
  /-- Zwangsausgleich, §§ 141, 154 und 156 KO. -/
  | zwangsausgleich
  /-- Zuständigkeit des Bezirksgerichts, § 182 KO. -/
  | bezirksgericht
  /-- Eine andere Regel der Novelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Art IV Abs 2 und 3 BGBl. Nr. 974/1993 mit 8 Ob 342/98x: Gilt die Regel für einen Antrag in diesem Konkurs? Voraussetzung: Der Schuldner ist ein Mensch und das Verfahren lief beim Antrag noch. Gilt die Novelle nach `Novelle.anwendbar` oder ist das nicht geklärt, bleibt es dabei. Gilt sie nicht, macht Abs 3 ab 1. Jänner 1995 Ausnahmen. Für §§ 193 bis 198 `offen`: Abs 3 lässt den Antrag auf einen Zahlungsplan zu, nennt diese Regeln aber nicht. `none`: Die Tage passen nicht zusammen.
    * @key art4@NOR12160292/abs3 -/
def Privatregel.imKonkurs (r : Privatregel) (k : Konkurs) (antrag : Datum) : Option Ausgang :=
  if !k.moeglich || Datum.lt antrag k.eroeffnet then none
  else (Novelle.privatkonkurs1995.anwendbar (k.am antrag)).map fun a =>
    if a ≠ .ausgeschlossen || Datum.lt antrag ⟨1995, 1, 1⟩ then a
    else match r with
      | .bezirksgericht | .andere => .ausgeschlossen
      | .zahlungsplan => .offen
      | .schuldenbefreiung | .zwangsausgleich => .besteht

/-- Konkurs von 1993: Die Schuldenbefreiung kann man ab 1. Jänner 1995 beantragen, das Verfahren bleibt aber beim alten Gericht. In einem Konkurs von 1995 gelten alle Regeln. -/
theorem ko_alter_privatkonkurs :
    let alt : Konkurs := ⟨⟨1993, 4, 1⟩, none, none⟩
    let neu : Konkurs := ⟨⟨1995, 1, 1⟩, none, none⟩
    let alle : List Privatregel := [.schuldenbefreiung, .zahlungsplan, .zwangsausgleich, .bezirksgericht, .andere]
    alle.map (·.imKonkurs alt ⟨1994, 12, 31⟩) = List.replicate 5 (some .ausgeschlossen) ∧ alle.map (·.imKonkurs alt ⟨1995, 1, 1⟩) = [some .besteht, some .offen, some .besteht, some .ausgeschlossen, some .ausgeschlossen] ∧ alle.map (·.imKonkurs neu ⟨1995, 1, 1⟩) = List.replicate 5 (some .besteht) ∧
    alle.map (·.imKonkurs ⟨⟨1994, 12, 31⟩, none, none⟩ ⟨1995, 1, 1⟩) = [some .besteht, some .offen, some .besteht, some .ausgeschlossen, some .ausgeschlossen] ∧ Privatregel.schuldenbefreiung.imKonkurs neu ⟨1994, 12, 31⟩ = none ∧ Privatregel.schuldenbefreiung.imKonkurs ⟨⟨1993, 4, 1⟩, some ⟨1993, 3, 1⟩, none⟩ ⟨1995, 6, 1⟩ = none := by
  decide

/-- **Eine Antwort je Frage:** Für alles, was Abs 3 nicht eigens regelt, sagt `Privatregel.imKonkurs` dasselbe wie `Novelle.anwendbar`, auch nach einem Ausgleich und nach einer Wiederaufnahme vor dem Antrag. -/
theorem ko_privatkonkurs_eine_antwort (k : Konkurs) (antrag : Datum) (h : Datum.lt antrag k.eroeffnet = false) (hw : ∀ w ∈ k.wiederaufnahme, Datum.le w antrag = true) :
    Privatregel.andere.imKonkurs k antrag = Novelle.privatkonkurs1995.anwendbar k ∧ Privatregel.bezirksgericht.imKonkurs k antrag = Novelle.privatkonkurs1995.anwendbar k := by
  have hk : k.am antrag = k := by
    obtain ⟨e, w, a⟩ := k
    cases w with
    | none => rfl
    | some w => simp [Konkurs.am, Option.filter, hw w rfl]
  have aux : ∀ o : Option Ausgang, (o.map fun a => if a ≠ .ausgeschlossen || Datum.lt antrag ⟨1995, 1, 1⟩ then a else .ausgeschlossen) = o := by
    intro o; cases o with
    | none => rfl
    | some a => cases a <;> simp
  by_cases hm : k.moeglich = true
  · simp only [Privatregel.imKonkurs, hk, hm, h]
    exact ⟨aux _, aux _⟩
  · simp [Privatregel.imKonkurs, Novelle.anwendbar, hm]

/-- Konkurs von 1993, wieder aufgenommen am 1. April 1996: Für einen Antrag danach ist nicht geklärt, ob die Novelle gilt. Für einen Antrag davor zählt die Wiederaufnahme nicht. Wurde er schon Ende 1994 wieder aufgenommen, bleibt es bei den Ausnahmen des Abs 3. -/
theorem ko_privatkonkurs_wiederaufnahme :
    let k (w : Datum) : Konkurs := ⟨⟨1993, 4, 1⟩, some w, none⟩
    Privatregel.schuldenbefreiung.imKonkurs (k ⟨1996, 4, 1⟩) ⟨1996, 4, 1⟩ = some .offen ∧ Privatregel.bezirksgericht.imKonkurs (k ⟨1996, 4, 1⟩) ⟨1996, 4, 1⟩ = some .offen ∧ Privatregel.schuldenbefreiung.imKonkurs (k ⟨1996, 4, 1⟩) ⟨1996, 3, 31⟩ = some .besteht ∧ Privatregel.schuldenbefreiung.imKonkurs (k ⟨1994, 12, 31⟩) ⟨1995, 1, 1⟩ = some .besteht ∧ Privatregel.bezirksgericht.imKonkurs (k ⟨1994, 12, 31⟩) ⟨1995, 1, 1⟩ = some .ausgeschlossen := by
  decide

/-- Art IV Abs 4: Macht ein früherer Konkurs oder eine frühere Abweisung mangels Vermögens den neuen Antrag eines Menschen unzulässig? `frueher`: Tag der Aufhebung oder Abweisung. Liegt er ab 1995, sagt dieser Absatz nichts.
    * @key art4@NOR12160292/abs4/satz1 -/
def fruehererKonkursHindert (frueher : Datum) : Ausgang := if Datum.lt frueher ⟨1995, 1, 1⟩ then .ausgeschlossen else .nichtGeregelt

/-- Ein Konkurs, der 1994 aufgehoben wurde, steht einem neuen Antrag nicht im Weg. -/
theorem ko_frueherer_konkurs : fruehererKonkursHindert ⟨1994, 12, 31⟩ = .ausgeschlossen ∧ fruehererKonkursHindert ⟨1995, 1, 1⟩ = .nichtGeregelt := by
  decide

/-! ## Bekanntmachung vor der Ediktsdatei (bis 1999) -/

/-- Wo ein Beschluss bekannt gemacht wird. -/
inductive Ort where
  /-- Tafel des Gerichts, das den Beschluss gefasst hat. -/
  | gerichtstafel
  /-- Amtsblatt zur Wiener Zeitung. -/
  | amtsblatt
  /-- Zentralblatt für die Eintragungen in das Firmenbuch. -/
  | zentralblatt
  /-- Ediktsdatei im Internet, damals „Insolvenzdatei“ (§ 173a KO). -/
  | ediktsdatei
  deriving DecidableEq, Repr

/-- Eine Bekanntmachung. -/
structure Bekanntmachung where
  /-- Bekanntmachung nach § 121 Abs 3, § 130 Abs 1 und 4, § 200 Abs 2 und 3 oder § 205 Abs 2 KO; dafür genügte die Gerichtstafel. `false` heißt: eine der anderen, die Art XII Abs 5 aufzählt. Bei weiteren Beschlüssen sagt der Absatz nichts. -/
  nurTafel : Bool
  /-- Schuldenregulierungsverfahren (Privatkonkurs). -/
  privatkonkurs : Bool
  /-- Geringfügiger Konkurs. -/
  geringfuegig : Bool
  /-- Eröffnung oder Aufhebung des Konkurses. Nie zugleich mit `nurTafel`. -/
  eroeffnungOderAufhebung : Bool
  deriving DecidableEq, Repr

/-- Muss dort bekannt gemacht werden? -/
inductive Gebot where
  /-- Ja. -/
  | muss
  /-- Es kann unterbleiben. -/
  | kann
  /-- Nicht vorgesehen. -/
  | nein
  deriving DecidableEq, Repr

/-- Art XII Abs 5 BGBl. I Nr. 114/1997: Muss an diesem Tag dort bekannt gemacht werden? Ab 2000 mit § 173a KO. `none`: vor dem 1. Oktober 1997, oder die Angaben passen nicht zusammen. Für Konkurse, die nach dem 30. September 1997 eröffnet wurden; ältere siehe `## Auslegung`.
    * @key art12@NOR12160333/abs5/satz1-2 -/
def Bekanntmachung.gebot (b : Bekanntmachung) (tag : Datum) (o : Ort) : Option Gebot :=
  if Datum.lt tag ⟨1997, 10, 1⟩ || (b.nurTafel && b.eroeffnungOderAufhebung) then none
  else if Datum.le ⟨2000, 1, 1⟩ tag then some (if o = .ediktsdatei then .muss else .nein)
  else
    let zeitung : Gebot := if b.nurTafel then .nein else if b.geringfuegig && !b.eroeffnungOderAufhebung then .kann else .muss
    some <| match o with
      | .gerichtstafel => .muss
      | .amtsblatt => zeitung
      | .zentralblatt => if b.privatkonkurs then .nein else zeitung
      | .ediktsdatei => .nein

/-- Art XII Abs 5 letzter Satz mit 8 Ob 231/98y, ab 2000 § 173a und § 174 Abs 2 KO mit RS0110969 und 8 Ob 168/00i: Welche Bekanntmachung zählt für die Rechtswirkungen und für den Beginn der Fristen? `none`: vor dem 1. Oktober 1997.
    * @key art12@NOR12160333/abs5/satz3 -/
def massgeblicherOrt (tag : Datum) : Option Ort :=
  if Datum.lt tag ⟨1997, 10, 1⟩ then none else some (if Datum.le ⟨2000, 1, 1⟩ tag then .ediktsdatei else .gerichtstafel)

/-- Eröffnung am 15. Juni 1998: Tafel, Amtsblatt und Zentralblatt, im Privatkonkurs ohne Zentralblatt. Andere Beschlüsse in geringfügigen Konkursen mussten nicht in die Zeitung. Ab 2000 zählt die Ediktsdatei. Die Regel beginnt am 1. Oktober 1997, nicht schon am Tag nach der Kundmachung. -/
theorem ko_bekanntmachung :
    let orte : List Ort := [.gerichtstafel, .amtsblatt, .zentralblatt, .ediktsdatei]
    let g (b : Bekanntmachung) (d : Datum) := orte.map (b.gebot d)
    let eroeffnung : Bekanntmachung := ⟨false, false, false, true⟩
    g eroeffnung ⟨1998, 6, 15⟩ = [some .muss, some .muss, some .muss, some .nein] ∧ g { eroeffnung with privatkonkurs := true } ⟨1998, 6, 15⟩ = [some .muss, some .muss, some .nein, some .nein] ∧ g { eroeffnung with geringfuegig := true } ⟨1998, 6, 15⟩ = [some .muss, some .muss, some .muss, some .nein] ∧ g ⟨false, false, true, false⟩ ⟨1998, 6, 15⟩ = [some .muss, some .kann, some .kann, some .nein] ∧ g ⟨false, false, false, false⟩ ⟨1998, 6, 15⟩ = [some .muss, some .muss, some .muss, some .nein] ∧ g ⟨true, false, true, false⟩ ⟨1998, 6, 15⟩ = [some .muss, some .nein, some .nein, some .nein] ∧
    g { eroeffnung with nurTafel := true } ⟨1998, 6, 15⟩ = [none, none, none, none] ∧ g eroeffnung ⟨1997, 9, 13⟩ = [none, none, none, none] ∧ g eroeffnung ⟨1997, 9, 30⟩ = [none, none, none, none] ∧ g eroeffnung ⟨1997, 10, 1⟩ = [some .muss, some .muss, some .muss, some .nein] ∧ g eroeffnung ⟨1999, 12, 31⟩ = [some .muss, some .muss, some .muss, some .nein] ∧ g eroeffnung ⟨2000, 1, 1⟩ = [some .nein, some .nein, some .nein, some .muss] ∧
    massgeblicherOrt ⟨1997, 9, 30⟩ = none ∧ massgeblicherOrt ⟨1997, 10, 1⟩ = some .gerichtstafel ∧ massgeblicherOrt ⟨1999, 12, 31⟩ = some .gerichtstafel ∧ massgeblicherOrt ⟨2000, 1, 1⟩ = some .ediktsdatei := by
  decide

/-- In einem Konkurs vom 1. Oktober 1997 wechseln `Bekanntmachung.gebot`, `massgeblicherOrt` und `SpaeteRegel.gilt` am selben Tag zur Datei. -/
theorem ko_insolvenzdatei_gleich :
    [(⟨1997, 10, 1⟩ : Datum), ⟨1999, 12, 31⟩, ⟨2000, 1, 1⟩, ⟨2009, 12, 31⟩].all (fun d =>
      (SpaeteRegel.insolvenzdatei2000.gilt ⟨⟨1997, 10, 1⟩, none, none⟩ d = some .besteht) = ((⟨false, false, false, true⟩ : Bekanntmachung).gebot d .ediktsdatei = some .muss) ∧
      (SpaeteRegel.insolvenzdatei2000.gilt ⟨⟨1997, 10, 1⟩, none, none⟩ d = some .besteht) = (massgeblicherOrt d = some .ediktsdatei)) = true := by
  decide

end AustrianLawLean.IO.KonkursordnungUebergang
