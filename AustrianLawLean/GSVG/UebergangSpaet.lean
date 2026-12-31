import AustrianLawLean.GSVG.UebergangAlter

/-!
# GSVG: spätere Übergangsbestimmungen (§§ 307 bis 372a ohne §§ 311, 327, 339, 359)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. § 307 (`NOR40061377`), §
308 (`NOR40094888`), § 309 (`NOR40094913`), § 310 (`NOR40066214`), § 312 (`NOR40080781`), § 313 (`NOR40080782`), § 314
(`NOR40080818`), § 315 (`NOR40085539`), § 316 (`NOR40088276`), § 317 (`NOR40088277`), § 318 (`NOR40088278`), § 319
(`NOR40174395`), § 320 (`NOR40102072`), § 321 (`NOR40102073`), § 322 (`NOR40102074`), § 323 (`NOR40102075`), § 324
(`NOR40103540`), § 325 (`NOR40104570`), § 326 (`NOR40110433`), § 328 (`NOR40114585`), § 329 (`NOR40114586`), § 330
(`NOR40114587`), § 331 (`NOR40114560`), § 332 (`NOR40120909`), § 333 (`NOR40123465`), § 334 (`NOR40120911`), § 335
(`NOR40120907`), § 336 (`NOR40120145`), § 337 (`NOR40134331`), § 338 (`NOR40123283`), § 340 (`NOR40125255`), § 341
(`NOR40130041`), § 342 (`NOR40134333`), § 343 (`NOR40136869`), § 344 (`NOR40137696`), § 345 (`NOR40137697`), § 346
(`NOR40146889`), § 347 (`NOR40146891`), § 348 (`NOR40146873`), § 349 (`NOR40151898`), § 350 (`NOR40153350`), § 351
(`NOR40150973`), § 352 (`NOR40151035`), § 353 (`NOR40154023`), § 354 (`NOR40161655`), § 355 (`NOR40164107`), § 356
(`NOR40167798`), § 357 (`NOR40178476`), § 358 (`NOR40174398`), § 360 (`NOR40174397`), § 361 (`NOR40176680`), § 362
(`NOR40178477`), § 363 (`NOR40178478`), § 364 (`NOR40182371`), § 365 (`NOR40190642`), § 365a (`NOR40191188`), § 366
(`NOR40190638`), § 367 (`NOR40196053`), § 368 (`NOR40196054`), § 369 (`NOR40198581`), § 370 (`NOR40198582`), § 371
(`NOR40204938`), § 372 (`NOR40204939`), § 372a (`NOR40209625`). BGBl. I Nr. 147/2026 ändert keine dieser Bestimmungen.

Ergänzend gelesen (historisch): § 298 in der Fassung vom 31. Dezember 2010 (`NOR40125251`), § 116a in der Fassung vom
1. Juni 2016 (`NOR40151032`).

Die meisten Bestimmungen regeln nur das Inkrafttreten, einmalige Zahlungen oder Pensionsanpassungen vergangener Jahre. Für heute
lebende Personen machen noch einen Unterschied: die Witwenpension nach § 313, das Wahlrecht nach § 318 Abs 3 sowie (in anderen
Modulen) die Angehörigen nach § 314 und die Kindererziehung nach § 364. Die Übrigen stehen unten mit Grund.

Personenkreis: Pensionisten und Hinterbliebene mit dem jeweils genannten Stichtag oder Todestag.

Zitate:
* **§ 313 Abs 2 Satz 2 GSVG:** „Auf Antrag der Witwe (des Witwers) bis längstens zum Ablauf des 31. Dezember 2008 sind die zitierten
  Bestimmungen auch auf Versicherungsfälle des Todes anzuwenden, die nach dem 1. Juni 2004 und vor dem 1. Jänner 2006 eingetreten
  sind“.
* **§ 318 Abs 3 Satz 1 GSVG:** „§ 298 Abs. 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 31/2007 ist auf Antrag des
  Pensionsbeziehers/der Pensionsbezieherin auch auf Alterspensionen mit Stichtag nach dem 31. Dezember 2003 und vor dem 1. Juli
  2007 anzuwenden.“
* **§ 298 Abs 7 Satz 2 GSVG:** „Gleiches gilt für Personen, die trotz Vorliegens der Voraussetzungen nach Abs. 9 erster Satz nicht
  die vorzeitige Alterspension bei langer Versicherungsdauer, sondern die Alterspension in Anspruch nehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Rechtssätze: `GSVG §314` und `§318` je Justiz und VwGH 0 Treffer. Die übrigen Bestimmungen, VfGH
und BVwG nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 318 Abs 3 nennt keine Antragsfrist; der Antrag wird darum ohne zeitliche Grenze gerechnet.
* § 364 begrenzt die neue Fassung des § 116a Abs 6 auf Geburten nach Februar 2017; Ersatzzeiten nach § 116a gibt es nur für Zeiten
  vor 2005, sodass für sie durchwegs die ältere Fassung gilt (siehe `GSVG.PvZeiten`).

## Befunde

* Das Wahlrecht für Personen, die statt der vorzeitigen die Alterspension nehmen, gibt es für Stichtage von 2004 bis Juni 2007 nur
  auf Antrag (`wahlrecht_stichtag`).

## Annahmen

* Ob der Anspruch nach Abs 9 erster Satz bestand und ob das alte Recht günstiger ist, sind Eingaben.

## Nicht modelliert

@nicht-modelliert p307: Inkrafttreten der 30. Novelle
@nicht-modelliert p308: Inkrafttreten und Außerkrafttreten zum BGBl. I Nr. 156/2004
@nicht-modelliert p309: Inkrafttreten, Außerkrafttreten und Ausführungsgesetze der Länder
@nicht-modelliert p310: Inkrafttreten
@nicht-modelliert p312: Inkrafttreten
@nicht-modelliert p313/abs1: Inkrafttreten
@nicht-modelliert p314/abs1: Inkrafttreten
@nicht-modelliert p314/abs2: für vor 2007 ins Firmenbuch eingetragene Personengesellschaften gilt § 2 Abs 1 Z 2 in der Fassung 1990, solange die Firma ohne Rechtsformzusatz fortgeführt wird; die alte Fassung nennt OHG, KG, OEG und KEG mit Kammermitgliedschaft und führt wie die geltende Z 2 zur Pflichtversicherung, daher kein Unterschied im Ergebnis
@nicht-modelliert p314/abs3-4: Angehörige vom 31. Juli 2006, gerechnet in `GSVG.KvAnspruch.haushaltsangehoerig`
@nicht-modelliert p315: Einmalzahlung für 2007, mit 1. Februar 2007 auszuzahlen, erledigt
@nicht-modelliert p316: Richtsätze und besondere Einmalzahlung für 2007, erledigt
@nicht-modelliert p317: Inkrafttreten und Außerkrafttreten der 32. Novelle
@nicht-modelliert p318/abs1: Inkrafttreten
@nicht-modelliert p318/abs2: Rechtskraft früherer Entscheidungen steht der Anwendung des § 26a nicht entgegen; Verfahrensregel ohne neue Rechtsfolge
@nicht-modelliert p318/abs3/satz2: Rechtskraft früherer Entscheidungen steht dem Antrag nicht entgegen; wirkt nur im Verfahren
@nicht-modelliert p319/abs1-2: Inkrafttreten und Außerkrafttreten
@nicht-modelliert p319/abs3: keine Beitragserhöhung nur im Jahr 2008
@nicht-modelliert p319/abs4-6: Richtsätze und gestaffelte Pensionsanpassung nur für 2008; wirkt nur noch als Teil heutiger Pensionshöhen
@nicht-modelliert p319/abs7: Pensionsanpassung für 2009 und 2010, erledigt
@nicht-modelliert p320: Pensionsanpassung und Richtsätze für 2009, erledigt
@nicht-modelliert p321/abs1: Inkrafttreten
@nicht-modelliert p321/abs2: Anfall einer vorzeitigen Alterspension ab August 2008 nur bei Antrag bis Ende 2008, Frist abgelaufen
@nicht-modelliert p322: Energiekostenzuschuss für den Winter 2008/09, erledigt
@nicht-modelliert p323: Einmalzahlung für 2008, erledigt
@nicht-modelliert p324: Faktor 1,034 für die Richtsätze 2009, steckt in den heutigen Beträgen
@nicht-modelliert p325: Schutzbetrag der Witwenpension auf 1 671,20 € ab November 2008 und erstmals 2010 vervielfacht; der geltende Betrag kommt aus den Kundmachungen und wird in `GSVG.PvHinterbliebenenAusmass` über `ASVG.Witwenpensionsausmass264` gerechnet
@nicht-modelliert p326: Inkrafttreten der 34. Novelle
@nicht-modelliert p328: Inkrafttreten
@nicht-modelliert p329: Inkrafttreten; Abs 3 betrifft nur Feststellungen ab 2010, alle heutigen
@nicht-modelliert p330: Einmalzahlung 2009, erledigt
@nicht-modelliert p331: Inkrafttreten
@nicht-modelliert p332: Inkrafttreten
@nicht-modelliert p333: Inkrafttreten
@nicht-modelliert p334: Inkrafttreten; Abs 2 (§ 35 Abs 3 für Stichtage nach Juli 2010) betrifft alle heutigen Stichtage, `GSVG.Faelligkeit` rechnet die geltende Fassung
@nicht-modelliert p335: Inkrafttreten
@nicht-modelliert p336: Inkrafttreten
@nicht-modelliert p337: Inkrafttreten
@nicht-modelliert p338: Inkrafttreten; die Verordnung nach Abs 2 über den Beginn des Einbehalts von ausländischen Renten ist nicht gelesen
@nicht-modelliert p340: Inkrafttreten
@nicht-modelliert p341: Inkrafttreten
@nicht-modelliert p342/abs1: Inkrafttreten
@nicht-modelliert p342/abs2: gestaffelte Pensionsanpassung nur für 2012, erledigt
@nicht-modelliert p343: Inkrafttreten
@nicht-modelliert p344: Inkrafttreten
@nicht-modelliert p345/abs1-2: Inkrafttreten; Abs 2 wendet § 25 Abs 4a alt nur auf Beitragsgrundlagen bis 2012 an
@nicht-modelliert p345/abs3: Kürzung der Pensionsanpassung nur 2013 und 2014, erledigt
@nicht-modelliert p345/abs4: Alter 58 und 59 beim Tätigkeitsschutz für Stichtage 2013 bis 2016; `GSVG.PvErwerbsunfaehigkeit.taetigkeitsschutz` gibt 59 für 2016 und 60 ab 2017 über `ASVG.Invaliditaet255.schutzalter`, frühere Stichtage sind vorbei
@nicht-modelliert p345/abs5: Anrechnungssatz 14 vH bei der Ausgleichszulage nur im Jahr 2015
@nicht-modelliert p346: besondere Pensionsanpassung zum 1. Oktober 2012; wirkt nur noch als Teil heutiger Pensionshöhen
@nicht-modelliert p347/abs1: Inkrafttreten
@nicht-modelliert p347/abs2: Stichtagsregel zu § 25 Abs 3 APG (Abschlag für vor 1959 geborene Frauen), der dort selbst die Stichtage nach 2013 nennt; Höhe nicht gerechnet
@nicht-modelliert p348: Inkrafttreten der 41. Novelle und Übertritt der Zusatzversicherung bis Ende 2013, erledigt
@nicht-modelliert p349: Inkrafttreten
@nicht-modelliert p350: Inkrafttreten
@nicht-modelliert p351: Inkrafttreten
@nicht-modelliert p352: Inkrafttreten; Abs 4 betrifft Feststellungen ab 2014, alle heutigen
@nicht-modelliert p353: Inkrafttreten
@nicht-modelliert p354: Inkrafttreten
@nicht-modelliert p355: Inkrafttreten
@nicht-modelliert p356: Inkrafttreten und Auflösung des Überbrückungshilfefonds 2014
@nicht-modelliert p357: Inkrafttreten; § 132 Abs 5 tritt mit den Bestimmungen des § 689 Abs 1a ASVG in Kraft
@nicht-modelliert p358: Inkrafttreten, Außerkrafttreten und Prozentsatz 192 nur für 2016
@nicht-modelliert p360: Inkrafttreten und Frist für die Länder
@nicht-modelliert p361: Inkrafttreten; Auslandsdiener vom 31. Dezember 2015 und Kostenersatz 2015, erledigt
@nicht-modelliert p362: Inkrafttreten; Abs 3 betrifft Immobilienfonds der Versicherungsanstalt, die vor 2016 veranlagt waren
@nicht-modelliert p363: Inkrafttreten
@nicht-modelliert p364: Änderungen für die Familienzeit gelten für Geburten nach dem 28. Februar 2017; § 116a Abs 6 wirkt in `GSVG.PvZeiten.erziehungsVermutung`, der Familienzeitbonus selbst nur für solche Geburten
@nicht-modelliert p365: Inkrafttreten, erstmalige Vervielfachung 2018 und Evaluierungsauftrag
@nicht-modelliert p365a: Einmalzahlung 2016, erledigt
@nicht-modelliert p366: Inkrafttreten; Übergang für Krankengeld, das vor 2017 begonnen hat, in der Satzung
@nicht-modelliert p367: Inkrafttreten
@nicht-modelliert p368: Inkrafttreten
@nicht-modelliert p369: Pensionsanpassung nur für 2018; wirkt nur noch als Teil heutiger Pensionshöhen
@nicht-modelliert p370: § 104a Abs 1 in der Fassung 2017 für Arbeitsunfähigkeit ab 1. Juli 2018; die Befristung bis Juni 2022 entfiel nach der Verordnung BGBl. II Nr. 242/2022, gerechnet in `GSVG.KvGeld`; Evaluierungsauftrag
@nicht-modelliert p371: Inkrafttreten
@nicht-modelliert p372: Inkrafttreten
@nicht-modelliert p372a: Pensionsanpassung nur für 2019; wirkt nur noch als Teil heutiger Pensionshöhen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 313, 318 GSVG, § 298 Abs 7 GSVG | `wahlrecht_stichtag`, `witwen313_stichtage`

namespace AustrianLawLean.GSVG.UebergangSpaet

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 313: Witwen- und Witwerpension -/

/-- § 313 Abs 2: Ist § 145 Abs 3 bis 5a in der Fassung 2006 anzuwenden? Bei Tod nach 2005 ja; bei Tod nach dem 1. Juni 2004 und vor
    2006 nur auf Antrag der Witwe oder des Witwers bis Ende 2008; sonst nicht.
    @key p313/abs2/satz1, p313/abs2/satz2 -/
def neueWitwenbemessung313 (tod : Datum) (antrag : Option Datum) : Bool :=
  Datum.lt ⟨2005, 12, 31⟩ tod || (Datum.lt ⟨2004, 6, 1⟩ tod && antrag.any (fun a => a.le ⟨2008, 12, 31⟩))

/-! ## § 318 Abs 3: Wahlrecht für Stichtage 2004 bis Mitte 2007 -/

/-- § 318 Abs 3: Gilt § 298 Abs 7 in der Fassung 2007 für diesen Stichtag? Ab 1. Juli 2007 ja, für Stichtage von 2004 bis Juni 2007
    nur auf Antrag, vor 2004 nicht (dort gilt § 298 Abs 8).
    @key p318/abs3/satz1 -/
def neueFassung318 (stichtag : Datum) (antrag : Bool) : Bool :=
  Datum.lt ⟨2007, 6, 30⟩ stichtag || (Datum.lt ⟨2003, 12, 31⟩ stichtag && antrag)

/-- § 298 Abs 7 und § 318 Abs 3: das Recht vom 31. Dezember 2003 für eine Alterspension. Die Voraussetzungen erfüllt, wer sie für
    die Alterspension bis Ende 2003 erfüllt hat oder (nach der Fassung 2007) die vorzeitige nach Abs 9 erster Satz bis dahin hätte
    bekommen können und statt ihrer die Alterspension nimmt. `none`, wenn keines davon zutrifft.
    @key p298/abs7/satz2 -/
def wahlrecht318 (stichtag : Datum) (antrag erfuelltAlterspension2003 erfuelltAbs9 nimmtAlterspension : Bool)
    (guenstiger : Wertung) : Option Wertung :=
  UebergangAlter.altesRecht298
    (erfuelltAlterspension2003 || (neueFassung318 stichtag antrag && erfuelltAbs9 && nimmtAlterspension)) guenstiger

/-! ## Sätze und Beispiele -/

/-- § 318 Abs 3: Für die Personen nach Satz 2 entscheidet bei Stichtagen 2004 bis Juni 2007 der Antrag. -/
theorem wahlrecht_stichtag :
    wahlrecht318 ⟨2005, 1, 1⟩ false false true true ja = none ∧ wahlrecht318 ⟨2005, 1, 1⟩ true false true true ja = some ja ∧
    wahlrecht318 ⟨2007, 6, 30⟩ false false true true ja = none ∧ wahlrecht318 ⟨2007, 7, 1⟩ false false true true ja = some ja ∧
    wahlrecht318 ⟨2003, 12, 31⟩ true false true true ja = none ∧ wahlrecht318 ⟨2004, 1, 1⟩ true false true true ja = some ja ∧
    wahlrecht318 ⟨2008, 1, 1⟩ false false false true ja = none ∧ wahlrecht318 ⟨2008, 1, 1⟩ false false true false ja = none ∧
    wahlrecht318 ⟨2008, 1, 1⟩ false true false false nein = some nein := by decide +kernel

theorem witwen313_stichtage :
    neueWitwenbemessung313 ⟨2006, 1, 1⟩ none = true ∧ neueWitwenbemessung313 ⟨2005, 12, 31⟩ none = false ∧
    neueWitwenbemessung313 ⟨2004, 6, 2⟩ (some ⟨2008, 12, 31⟩) = true ∧
    neueWitwenbemessung313 ⟨2004, 6, 2⟩ (some ⟨2009, 1, 1⟩) = false ∧
    neueWitwenbemessung313 ⟨2004, 6, 1⟩ (some ⟨2008, 1, 1⟩) = false := by decide +kernel

end AustrianLawLean.GSVG.UebergangSpaet
