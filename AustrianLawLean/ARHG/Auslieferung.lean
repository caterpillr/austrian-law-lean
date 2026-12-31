import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.INVUEG.Uebergabe

/-!
# Auslieferung aus Österreich: Zulässigkeit nach dem ARHG (Auslieferungs- und Rechtshilfegesetz, BGBl. Nr. 529/1979)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer 10002441. Modelliert sind die Voraussetzungen und Hindernisse der Auslieferung aus Österreich an einen anderen Staat: §§ 1 bis 3 als
Eingaben, §§ 11, 12, 14, 15, 16, 17, 18, 19, 19a, 20, 21 und 22 als Hindernisse (II. Hauptstück, Erster Abschnitt).

Fassung: geltende Fassung am 31. Dezember 2026 (RIS-Gesamttext, Stand 30. 12. 2026). Dokumentnummern je Bestimmung:
§ 1 (`NOR12031545`), § 2 (`NOR12031546`), § 3 (`NOR12031547`), § 11 (`NOR12039065`), § 12 (`NOR12031556`), § 14 (`NOR12031558`), § 15 (`NOR12031559`), § 16 (`NOR12031560`), § 17 (`NOR40270725`), § 17a (`NOR40270729`),
§ 18 (`NOR12031562`), § 19 (`NOR12031563`), § 19a (`NOR40166663`), § 20 (`NOR12031564`), § 21 (`NOR12031565`),
§ 22 (`NOR12039066`).

Ergänzend gelesen, nicht unter „Fassung:“: §§ 1, 2 und 7 INVÜG (`NOR40270744`, `NOR40270745`,
`NOR40270750`, siehe `AustrianLawLean.INVUEG.Uebergabe`) und § 139 Abs 4 EU-JZG (`NOR40166639`).

Zitate (Wortlaut, Auszug):
* **§ 1:** „Die Bestimmungen dieses Bundesgesetzes finden nur insoweit Anwendung, als in zwischenstaatlichen Vereinbarungen nichts anderes
  bestimmt ist.“
* **§ 2:** „Einem ausländischen Ersuchen darf nur entsprochen werden, wenn die öffentliche Ordnung oder andere wesentliche Interessen der
  Republik Österreich nicht verletzt werden.“
* **§ 3 Abs 1:** „Einem ausländischen Ersuchen darf nur entsprochen werden, wenn gewährleistet ist, daß auch der ersuchende Staat einem
  gleichartigen österreichischen Ersuchen entsprechen würde.“
* **§ 11 Abs 1:** „Eine Auslieferung zur Verfolgung ist wegen vorsätzlich begangener Handlungen zulässig, die nach dem Recht des
  ersuchenden Staates mit einer mehr als einjährigen Freiheitsstrafe oder mit einer vorbeugenden Maßnahme dieser Dauer und nach
  österreichischem Recht mit einer mehr als einjährigen Freiheitsstrafe bedroht sind.“
* **§ 11 Abs 2:** „Eine Auslieferung zur Vollstreckung ist zulässig, wenn die Freiheitsstrafe oder vorbeugende Maßnahme wegen einer
  oder mehrerer der in Abs. 1 angeführten strafbaren Handlungen ausgesprochen worden ist und noch mindestens vier Monate zu
  vollstrecken sind. Mehrere Freiheitsstrafen oder ihre zu vollstreckenden Reste sind zusammenzurechnen.“
* **§ 16 Abs 1 und 3:** „Eine Auslieferung wegen strafbarer Handlungen, die der österreichischen Gerichtsbarkeit unterliegen, ist
  unzulässig.“ Abs 2 nennt die Ausnahmen (Z 1: stellvertretende Gerichtsbarkeit; Z 2: Vorzug des Verfahrens im ersuchenden Staat). Nach
  Abs 3 bleibt die Auslieferung auch dann unzulässig, wenn die Person im Inland rechtskräftig verurteilt, rechtskräftig freigesprochen
  oder aus anderen als den im § 9 Abs 3 angeführten Gründen außer Verfolgung gesetzt worden ist, im Fall der Z 2 überdies, wenn zu
  besorgen ist, dass sie im anderen Staat in der Gesamtauswirkung erheblich schlechter gestellt wäre.
* **§ 12 Abs 1:** „Eine Auslieferung österreichischer Staatsbürger ist unzulässig.“
* **§ 14:** „Eine Auslieferung ist unzulässig 1. wegen politischer strafbarer Handlungen, 2. wegen anderer strafbarer Handlungen,
  denen politische Beweggründe oder Ziele zugrunde liegen, es sei denn, daß unter Berücksichtigung aller Umstände des Einzelfalles,
  insbesondere der Art der Begehung, der angewendeten oder angedrohten Mittel oder der Schwere der eingetretenen oder beabsichtigten
  Folgen, der kriminelle Charakter der Tat den politischen überwiegt.“
* **§ 17 (Fassung ab 1. 11. 2025):** „Eine Auslieferung ist unzulässig, wenn die auszuliefernde Person wegen derselben Tat von einem
  anderen Staat abgeurteilt wurde, die Republik Österreich zur Anerkennung des Urteils verpflichtet ist und eine Sanktion oder
  vorbeugende Maßnahme bereits vollstreckt worden ist, gerade vollstreckt wird oder für den noch nicht vollstreckten Teil bedingt
  nachgesehen wurde oder nach dem Recht des Urteilsstaates nicht mehr vollstreckt werden kann.“
* **§ 18:** „Eine Auslieferung ist unzulässig, wenn die Verfolgung oder die Vollstreckung nach dem Recht des ersuchenden Staates oder
  nach österreichischem Recht verjährt ist.“
* **§ 19a Abs 1:** „Die Auslieferung zur Vollstreckung einer in Abwesenheit verhängten Freiheitsstrafe oder zur Vollziehung einer in
  Abwesenheit angeordneten vorbeugenden Maßnahme, die mit Freiheitsentziehung verbunden ist, ist nur zulässig, wenn die
  auszuliefernde Person 1. fristgerecht durch persönliche Ladung oder auf andere Weise von Zeit und Ort der Verhandlung, die zu der
  Entscheidung geführt hat, Kenntnis erlangt hat …; 2. … einen … Verteidiger … betraut hat und von diesem in der Verhandlung
  tatsächlich vertreten wurde; oder 3. …“
* **§ 20 Abs 1:** „Eine Auslieferung zur Verfolgung wegen einer nach dem Recht des ersuchenden Staates mit der Todesstrafe bedrohten
  strafbaren Handlung ist nur zulässig, wenn gewährleistet ist, daß die Todesstrafe nicht ausgesprochen werden wird.“
* **§ 21:** „Eine Auslieferung von Personen, die nach österreichischem Recht oder nach dem Recht des ersuchenden Staates zur Zeit der
  Tat strafunmündig waren, ist unzulässig.“
* **§ 22:** „Eine Auslieferung ist unzulässig, wenn sie die auszuliefernde Person unter Berücksichtigung der Schwere der ihr zur Last
  gelegten strafbaren Handlung wegen ihres jugendlichen Alters (§ 1 Z 2 des Jugendgerichtsgesetzes 1988), wegen ihres seit langem
  bestehenden inländischen Wohnsitzes oder aus anderen schwerwiegenden, in ihren persönlichen Verhältnissen gelegenen Gründen
  offenbar unverhältnismäßig hart träfe.“

## Geltungsbeginn

Das Modell gilt für die Fassung am 31. Dezember 2026. Die Fassung der §§ 17 und 17a nach BGBl. I Nr. 65/2025 gilt nach § 78 Abs 5 seit dem Tag
nach der Kundmachung (RIS: 1. 11. 2025). Für § 11 steht die frühere Fassung bis 28. 2. 1997, für § 17 die
frühere Fassung bis 31. 10. 2025, für § 22 die frühere bis 28. 2. 1997; § 19a gilt in der Fassung
`NOR40166663` seit 1. 1. 2015. Ältere Fassungen sind nicht modelliert. Die Funktion `zulaessigkeit` bezieht das Ergebnis auf einen
Stichtag (Feld `stichtag` des Falls; Lesart: der Tag, auf den die Auslieferung zu beurteilen ist). Liegt er vor dem 1. 11. 2025, dem
Inkrafttreten der Fassung von § 17, gibt sie `nichtGeregelt` aus, statt die heutige Regel auf einen früheren Fall anzuwenden.
Geht für den Fall ein zwischenstaatlicher Vertrag vor (§ 1; Feld `vorrangVertrag`), gibt sie ebenfalls `nichtGeregelt` aus.

**Wer ersucht** (Feld `staat`):
* **Mitgliedstaat der Europäischen Union:** Es gilt der Europäische Haftbefehl nach dem EU-JZG, das nicht modelliert ist (dazu VfGH
  15. 6. 2016, G 25/2016, ECLI:AT:VFGH:2016:G25.2016: ‚ein System der Übergabe auf Grund eines Europäischen Haftbefehls‘ hat die
  Regeln des Europäischen Auslieferungsübereinkommens ersetzt): `nichtGeregelt`. Ausnahme (§ 139 Abs 4 EU-JZG): Liegen die Taten
  zumindest teilweise vor dem 7. August 2002, gelten das ARHG und die Vereinbarungen, die am 1. Jänner 2004 in Geltung standen;
  dann rechnet das Modul das ARHG.
* **Island und Norwegen:** Die Übergabe richtet sich nach dem INVÜG mit dem EU-JZG (§ 2 Abs 1 INVÜG): `nichtGeregelt`. Ausnahme
  (§ 7 Abs 2 INVÜG): Liegen die Taten zumindest teilweise vor dem 7. August 2002, gilt das ARHG (`INVUEG.Uebergabe.anwendung`).
  Ohne Tatdaten ist offen, welches Recht gilt.
* **Vereinigtes Königreich:** Die Übergabe richtet sich nach dem INVÜG mit dem EU-JZG: `nichtGeregelt`. Die Ausnahme des § 7
  Abs 2 nennt es nicht.
* **Österreichische Staatsbürger** an Island, Norwegen oder das Vereinigte Königreich: „Die Auslieferung (Übergabe) österreichischer
  Staatsbürger richtet sich nach § 12 ARHG“ (§ 2 Abs 2 INVÜG): `unzulaessig`, auch ohne Ausnahme. Für EU-Mitgliedstaaten gilt das
  nicht (dort kann eine Übergabe nach dem EU-JZG möglich sein).
* **Anderer Staat:** das ARHG.

## Modell

* **Tatsachen** (Strafdrohung in vollen Monaten, Vorsatz, Staatsbürgerschaft, Alter, Abwesenheitsurteil, Todesstrafe, Vollstreckungsreste)
  sind Eingaben ohne Voreinstellung (`Bool`, `Nat`, `List Nat`). Ein Tatbestand, den die Tatsachen ausschließen, ist feststehend.
* **Rechtsfragen und Prognosen** sind Eingaben vom Typ `Grundlagen.Wertung.Wertung` ohne Voreinstellung. Sie werden nicht
  geraten. Ein Ergebnis ist `offen`, solange eine Wertung offen ist und keine andere feststehend ein Hindernis ergibt.
* **Feststehend schlägt offen:** Liegt ein Hindernis mit Sicherheit vor (`ja`), ist das Ergebnis `unzulaessig`, auch wenn
  andere Wertungen offen sind (`zulaessigkeit`).

§§ 2 und 3 Abs 1 prüft nach §§ 30 und 34 der Bundesminister für Justiz; das Modell führt sie als Hindernisse, weil einem
solchen Ersuchen nicht entsprochen werden darf.

Lesarten:
* **Monate.** ‚Mehr als einjährig‘ heißt mehr als 12 volle Monate; ‚mindestens vier Monate‘ heißt mindestens 4 volle Monate. Die
  Reste werden zuerst zusammengerechnet (§ 11 Abs 2 Satz 2) und die Summe in vollen Monaten eingegeben. Eine Strafdrohung, die nicht in vollen Monaten
  angegeben ist, ist keine Eingabe dieses Moduls (Annahme: das StGB gibt Drohungen in Monaten und Jahren an).
* **§ 14 Z 2 und § 15.** Die Aufzählung der Vorschriftenverletzung in § 15 Z 2 ist eine Eingabe (`ausschliesslichFiskalisch`), weil die
  Vorschriften ein Sammelmerkmal sind. Die Ausnahme des § 14 Z 2 („es sei denn …“) ist als Wertung `kriminellerCharakterUeberwiegt`
  geführt: `nicht` dieser Wertung ist das Hindernis dort.
* **§ 11 Abs 3 und § 17a** sind Ermessen (‚darf‘, ‚kann … für unzulässig erklärt werden‘): Sind ihre Voraussetzungen bejaht oder
  offen, ist das Ergebnis `offen`, nie ein sicheres Ja oder Nein. Abs 3 hilft nur über die Höhe der Strafdrohung oder des Ausmaßes
  hinweg; bei der Verfolgung bleibt eine nicht vorsätzliche Tat ein Hindernis.
* **§ 16 Abs 2 und 3.** Greift neben der Z 2 auch die Z 1, legt das Modell die Schlechterstellung nicht als Hindernis aus (Lesart:
  die Auslieferung stützt sich dann schon auf die Z 1).
* **§ 19a.** Die drei Alternativen sind nach dem Wortlaut „nur zulässig, wenn“ eine notwendige Bedingung: Keine Alternative ist ein
  Hindernis, wenn eine davon `ja` ist. Die Bestimmung betrifft nur die Auslieferung zur Vollstreckung, nicht die zur Verfolgung.
  Sind alle drei `nein`, steht das Hindernis nur fest, wenn auch die Zusicherung nach Abs 2 verneint ist; ist sie erteilt oder noch
  offen, ist das Ergebnis `offen` (Lesart: der Text ordnet die Einholung an, sagt aber nicht, was eine erteilte Zusicherung bewirkt).
  Ob eine Alternative vorliegt, ist eine Wertung.
* **§ 11 Abs 1 und 2 als Voraussetzung.** Die Auslieferung zur Verfolgung oder zur Vollstreckung ist nur zulässig, wenn einer der
  beiden Tatbestände feststeht (`verfolgungFestgestellt` oder `vollstreckungFestgestellt`). Fehlen beide, ist das ein Hindernis
  (feststehend, da die Eingaben Tatsachen sind).

## Rechtsprechung

Im Modell verwendet sind die folgenden Rechtssätze; die Wertungen bleiben Eingaben. Durchgesehen sind außerdem die Treffer beim VfGH (auf
Ebene des Gesetzes, die drei ältesten Entscheidungen nicht), beim VwGH, beim BVwG und zu § 12 bei den ordentlichen Gerichten, die übrigen
Treffer nicht. RS0087092 ist nur in der gekürzten Fassung der Trefferliste gelesen.

* **RS0111531** (OGH 15. 12. 1998, 11 Os 139/98, ECLI:AT:OGH0002:1998:0110OS00139.98.1215.000): Dem Europäischen
  Auslieferungsübereinkommen ist ein dem § 22 ARHG entsprechendes Hindernis fremd. Geht ein Vertrag vor (§ 1), darf die Härteklausel
  nicht deshalb angewendet werden, weil er dazu schweigt: `vorrangVertrag` ist dann zu bejahen
  (`rechtsprechung_haertefall_uebereinkommen`).
* **RS0087109** (OGH 7. 5. 1992, 12 Os 36/92): Entscheidungen, die dem Urteil nachfolgen, einschließlich des Widerrufs einer bedingten Strafnachsicht,
  fallen nicht mehr in den Schutzbereich des § 19.
* **RS0087092** (OGH 6. 7. 1994, 13 Os 41/94): Bei komplexen politischen Delikten erfasst das Verbot auch den mit dem politischen
  zusammentreffenden gemeinrechtlichen Teil.
* **RS0118200** (OGH 13. 11. 2003, 12 Os 111/03, ECLI:AT:OGH0002:2003:0120OS00111.03.1113.000): Die bloße Möglichkeit von
  Übergriffen, die in jedem Rechtsstaat vorkommen, macht die Auslieferung nicht unzulässig.

## Befunde

* Beträgt das Höchstmaß in einer der beiden Rechtsordnungen 12 Monate oder weniger, ist der Grundfall des § 11 Abs 1 nicht erfüllt
  (`verfolgung_leichte_strafe_nein`, `verfolgung_leichte_strafe_ersuchend_nein`); offen bleibt nur die Zusatzauslieferung nach Abs 3.
* Ein österreichischer Staatsbürger wird nach § 12 Abs 1 nicht ausgeliefert; das Hindernis steht fest, sofern kein Vertrag vorgeht, der
  Stichtag nach dem 31. 10. 2025 liegt und das Ersuchen nicht aus einem EU-Mitgliedstaat kommt (dann gibt `zulaessigkeit` `unzulaessig`).
* Beim Abwesenheitsurteil zur Vollstreckung steht das Hindernis genau dann fest, wenn alle drei Alternativen des § 19a Abs 1 und
  die Zusicherung nach Abs 2 verneint sind (`abwesenheit_hindernis_nur_ohne_alternative`).
* Ein Ergebnis `keinHindernisHier` heißt nur: keines der hier modellierten Hindernisse liegt vor. Es ist keine Zulässigkeit nach dem
  ganzen Gesetz (Spezialität, Gegenstände, Zuständigkeit, Verfahren sind nicht modelliert).

## Nicht modelliert

* § 10 (allgemeiner Grundsatz) und § 13 (Verbot der Ausweisung bei anhängigem Auslieferungsverfahren): kein eigenes Hindernis der Auslieferung.
* § 3 Abs 2 bis 4 (Gegenseitigkeit als Verbot für Österreich, Auskunft des Ministers, Zusicherung) und § 4 (Bedingungen eines Staates):
  Verfahrens- und Verwaltungsregeln ohne Rechtsfolge für die Zulässigkeit; § 3 Abs 3 verlangt eine Auskunft, wenn die Gegenseitigkeit
  zweifelhaft ist (dann ist die Eingabe `gegenseitigkeitNichtGewaehrleistet` offen).
* § 5 (Kosten), § 6 (Zoll- und Devisenvorschriften stehen einer Ausfolgung nicht entgegen), § 7 (Reisedokumente), § 8 (Begriff der
  vorbeugenden Maßnahme), § 9 Abs 1 bis 4 (Anwendung der StPO, Absehen von der Verfolgung) und § 9a (Datenübermittlung an Drittstaaten):
  kein Hindernis der Auslieferung in diesem Modell; die Regeln über Absehen und Datenübermittlung sind eigene Verfahren.
* § 78 (Übergangsbestimmungen zu den Novellen ab 2018) und Art. 7, Art. 24 (Übergangsregeln der Novellen von 2004 und 2007): sie
  betreffen die §§ 9 bis 76 mit anderen Ziffern und nicht die §§ 11 bis 22; für die Zulässigkeit dieser Paragraphen ohne Wirkung.
* § 79 (Umsetzung von Richtlinien) und § 80 (Vollziehung): ohne Rechtsfolge im Modell.
* § 12 Abs 2 (vorläufige Übergabe zur Rechtshilfe): Ausnahme zur Verbotsnorm, Verfahrenshandlung.
* § 15 Schlussteil: die Zusammensetzung der Aufzählung ist als Sammelmerkmal eingegeben (siehe Modell).
* § 18 (Verjährung): die Verjährungsfristen selbst (StGB, Recht des ersuchenden Staates) sind nicht berechnet. `verjaehrt` ist eine
  Eingabe, und wer sie setzt, hat die Fristen nach dem jeweiligen Recht zu prüfen.
* § 19 Z 1 bis 3: „zu besorgen ist“ ist eine Prognose; die drei Bedingungen sind eingegeben.
* § 9 Abs 3 (Absehen von der Verfolgung) wirkt auf § 16 Abs 3: Eine Einstellung aus diesem Grund ist in `inlaendischRechtskraft`
  nicht zu bejahen.
* Das Übergabeverfahren nach EU-JZG und INVÜG (auch wenn das EU-JZG zur Anwendung kommt) und das Handelsabkommen mit dem
  Vereinigten Königreich.
* § 23 (Spezialität), § 24 (mehrere Ersuchen), § 25 (Ausfolgung von Gegenständen), § 26 bis § 80 (Zuständigkeit, Verfahren, Auslieferung
  durch Österreich an einen anderen Staat, Rechtshilfe, Umsetzung): nicht Teil dieses Moduls. Die Verfahrensfristen von § 29 bis § 32
  sind nicht modelliert.
* § 8 (unbestimmte Dauer: Höchstmaß): bei den Eingaben zu § 11 zu berücksichtigen.

-/

-- Modultabelle: §§ 1 bis 3, 11, 12, 14 bis 22 ARHG (Zulässigkeit der Auslieferung, ohne §§ 10 und 13) | `zulaessigkeit`, `verfolgungFestgestellt`, `abwesenheitHindernis`

namespace AustrianLawLean.ARHG.Auslieferung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 11 Abs 1: Tatsachen für die Auslieferung zur Verfolgung. Die Höchstmaße sind in vollen Monaten eingegeben. -/
structure Verfolgungsfall where
  /-- Höchstmaß nach dem Recht des ersuchenden Staates, in vollen Monaten. -/
  ersuchenderStaatMonate : Nat
  /-- Höchstmaß nach österreichischem Recht, in vollen Monaten; bei Jugendlichen ohne die Änderung nach § 5 Z 4 JGG (Eingabe ist das
      Höchstmaß nach dem Gesetz, das der Abs 1 Satz 2 meint). -/
  oesterreichMonate : Nat
  /-- Die Handlung ist vorsätzlich begangen (Tatsache). -/
  vorsaetzlich : Bool

/-- § 11 Abs 1: ‚mehr als einjährig‘ in beiden Rechtsordnungen (mehr als 12 volle Monate) und Vorsatz. Eine Tatsache, keine Wertung.
    Die Eingabe für das österreichische Höchstmaß ist ohne die Änderung nach § 5 Z 4 JGG (Satz 2); ob ein Antrag oder eine
    Ermächtigung zur Verfolgung vorliegt, ist keine Eingabe (Satz 3).
    @key 10002441/p11/abs1/satz1, 10002441/p11/abs1/satz2, 10002441/p11/abs1/satz3 -/
def verfolgungFestgestellt (f : Verfolgungsfall) : Bool :=
  f.vorsaetzlich && decide (12 < f.ersuchenderStaatMonate) && decide (12 < f.oesterreichMonate)

/-- § 11 Abs 2: Tatsachen für die Auslieferung zur Vollstreckung. -/
structure Vollstreckungsfall where
  /-- Die Strafe ist wegen einer Handlung nach Abs 1 ausgesprochen (Tatsache). -/
  wegenVerfolgbarerHandlung : Bool
  /-- Die Summe aller noch zu vollstreckenden Strafen und Reste in vollen Monaten (erst zusammenrechnen, dann volle Monate). -/
  restSummeVolleMonate : Nat

/-- § 11 Abs 2: Vollstreckung zulässig, wenn die Strafe wegen einer solchen Handlung ausgesprochen ist und die zusammengerechneten
    Reste mindestens vier volle Monate ausmachen.
    @key 10002441/p11/abs2/satz1, 10002441/p11/abs2/satz2 -/
def vollstreckungFestgestellt (f : Vollstreckungsfall) : Bool :=
  f.wegenVerfolgbarerHandlung && decide (4 ≤ f.restSummeVolleMonate)

/-- Der ersuchende Staat. -/
inductive ErsuchenderStaat where
  /-- Ein Mitgliedstaat der Europäischen Union. -/
  | euMitgliedstaat
  /-- Island oder Norwegen. -/
  | islandOderNorwegen
  /-- Das Vereinigte Königreich. -/
  | vereinigtesKoenigreich
  /-- Jeder andere Staat. -/
  | andererStaat
  deriving DecidableEq, Repr

/-- Alle Eingaben für die Zulässigkeit der Auslieferung aus Österreich. Tatsachen ohne Voreinstellung, Wertungen ohne Voreinstellung. -/
structure Fall where
  /-- Stichtag, auf den die Zulässigkeit bezogen wird (Lesart: Tag der Entscheidung über die Auslieferung). -/
  stichtag : Datum
  /-- § 11 Abs 1: Verfolgung. -/
  verfolgung : Verfolgungsfall
  /-- § 11 Abs 2: Vollstreckung. -/
  vollstreckung : Vollstreckungsfall
  /-- § 1: ein zwischenstaatlicher Vertrag bestimmt etwas anderes (Tatsache). Auch zu bejahen, wenn der Vertrag die Hindernisse
      abschließend regelt und zu einem Hindernis dieses Gesetzes schweigt (RS0111531 zu § 22). -/
  vorrangVertrag : Bool
  /-- Der ersuchende Staat (Tatsache). -/
  staat : ErsuchenderStaat
  /-- Tage, an denen die Taten begangen wurden (bei Dauertaten der erste Tag); nur für § 7 Abs 2 INVÜG und § 139 Abs 4 EU-JZG. -/
  tatdaten : List Datum
  /-- § 2: die öffentliche Ordnung oder andere wesentliche Interessen Österreichs werden verletzt. -/
  oeffentlicheOrdnungVerletzt : Wertung
  /-- § 3 Abs 1: Gegenseitigkeit ist nicht gewährleistet (ja heißt: Hindernis). -/
  gegenseitigkeitNichtGewaehrleistet : Wertung
  /-- § 12 Abs 1: österreichischer Staatsbürger (Tatsache). -/
  oesterreicher : Bool
  /-- § 16 Abs 1: die Tat unterliegt der österreichischen Gerichtsbarkeit. -/
  inlaendischeGerichtsbarkeit : Wertung
  /-- § 16 Abs 2 Z 1: die Gerichtsbarkeit wird nur stellvertretend für einen anderen Staat ausgeübt. -/
  inlaendischStellvertretend : Wertung
  /-- § 16 Abs 2 Z 2: dem Verfahren im ersuchenden Staat ist wegen besonderer Umstände der Vorzug zu geben. -/
  inlaendischVorzugErsuchend : Wertung
  /-- § 16 Abs 3 Satz 2: erhebliche Schlechterstellung durch eine Verurteilung im anderen Staat ist zu besorgen. -/
  erheblichSchlechterGestellt : Wertung
  /-- § 16 Abs 3 Satz 1: im Inland rechtskräftig verurteilt, rechtskräftig freigesprochen oder aus anderen als den im § 9 Abs 3
      angeführten Gründen außer Verfolgung gesetzt. -/
  inlaendischRechtskraft : Wertung
  /-- § 11 Abs 3: es wird zugleich wegen einer anderen Handlung oder Strafe ausgeliefert, für die Abs 1 oder 2 erfüllt ist. -/
  zusatzZuGrundfall : Wertung
  /-- § 17a: die Voraussetzungen ohne die fehlende Anerkennungspflicht (dieselbe Tat rechtskräftig abgeurteilt, Vollstreckung
      erledigt, neuerliche Verfolgung nicht geboten). -/
  p17aVoraussetzungen : Wertung
  /-- § 11 Abs 1 und 2: die Auslieferung ist zur Verfolgung (true) oder zur Vollstreckung (false) beantragt (Tatsache). -/
  zurVerfolgung : Bool
  /-- § 14 Z 1: politische strafbare Handlung. -/
  politischeHandlung : Wertung
  /-- § 14 Z 2: Beweggründe oder Ziele sind politisch. -/
  politischeBeweggruende : Wertung
  /-- § 14 Z 2, Ausnahme „es sei denn“: der kriminelle Charakter überwiegt den politischen. -/
  kriminellerCharakterUeberwiegt : Wertung
  /-- § 15 Z 1: nach österreichischem Recht ausschließlich militärischer Art (Tatsache als Wertung). -/
  ausschliesslichMilitaerisch : Wertung
  /-- § 15 Z 2 (nach österreichischem Recht ausschließlich): Verletzung der dort genannten Abgaben-, Monopol-, Zoll-, Devisen- und
      Warenvorschriften (Sammelmerkmal als Eingabe). -/
  ausschliesslichFiskalisch : Wertung
  /-- § 17: wegen derselben Tat von einem anderen Staat abgeurteilt. -/
  gleicheTat : Wertung
  /-- § 17: die Republik Österreich ist zur Anerkennung des Urteils verpflichtet. -/
  anerkennungPflicht : Wertung
  /-- § 17: die Sanktion ist vollstreckt, wird vollstreckt, ist für den Rest bedingt nachgesehen oder nach dem Urteilsrecht nicht mehr vollstreckbar. -/
  sanktionErledigt : Wertung
  /-- § 18: Verfolgung oder Vollstreckung ist nach dem Recht des ersuchenden Staates oder nach österreichischem Recht verjährt. -/
  verjaehrt : Wertung
  /-- § 19 Z 1: das Strafverfahren im ersuchenden Staat entspricht Art. 3 und 6 EMRK nicht. -/
  verletzungArt3Art6 : Wertung
  /-- § 19 Z 2: die Strafe würde nicht Art. 3 EMRK entsprechend vollstreckt. -/
  vollstreckungArt3 : Wertung
  /-- § 19 Z 3: Verfolgung wegen Abstammung, Rasse, Religion, Gruppe, Staatsangehörigkeit oder politischer Anschauung, oder andere
      schwerwiegende Nachteile aus einem dieser Gründe (Auslieferungsasyl). -/
  verfolgungAusGrund : Wertung
  /-- § 19a: Auslieferung zur Vollstreckung einer in Abwesenheit verhängten Freiheitsentziehung (Tatsache). -/
  inAbwesenheitFreiheitsentziehend : Bool
  /-- § 19a Abs 1 Z 1: fristgerecht Kenntnis von Zeit und Ort der Verhandlung, mit Belehrung. -/
  kenntnisDerLadung : Wertung
  /-- § 19a Abs 1 Z 2: Verteidiger in Kenntnis der Verhandlung betraut und tatsächlich vertreten. -/
  verteidigerVertreten : Wertung
  /-- § 19a Abs 1 Z 3: nach Zustellung des Urteils und Belehrung über das Recht auf Neudurchführung oder Rechtsmittel ausdrücklicher
      Verzicht (lit a) oder innerhalb der Fristen kein Antrag und kein Rechtsmittel (lit b). -/
  verzichtOderVersaeumnis : Wertung
  /-- § 19a Abs 2: eine ausreichende Zusicherung des ersuchenden Staates liegt vor. -/
  zusicherungNeudurchfuehrung : Wertung
  /-- § 20 Abs 1 und 2: die Todesstrafe ist für die Tat angedroht (Verfolgung) oder verhängt (Vollstreckung; Tatsache). -/
  todesstrafe : Bool
  /-- § 20 Abs 1: gewährleistet, dass die Todesstrafe nicht ausgesprochen wird. -/
  todesstrafeZugesichert : Wertung
  /-- § 20 Abs 3: eine angedrohte oder verhängte Strafe oder Maßnahme entspricht Art. 3 EMRK nicht. -/
  strafeWidrigArt3 : Wertung
  /-- § 20 Abs 3 mit Abs 1: gewährleistet, dass eine solche Strafe nicht ausgesprochen wird. -/
  art3StrafeZugesichert : Wertung
  /-- § 21: nach österreichischem Recht zur Tatzeit strafunmündig (Tatsache). -/
  unmuendigNachOesterreich : Bool
  /-- § 21: nach dem Recht des ersuchenden Staates zur Tatzeit strafunmündig (Tatsache). -/
  unmuendigNachErsuchen : Bool
  /-- § 22: die Auslieferung träfe die Person offenbar unverhältnismäßig hart (Gesamturteil). -/
  offenbarUnverhaeltnismaessigHart : Wertung
  /-- § 22: jugendliches Alter nach § 1 Z 2 JGG. -/
  jugendlichesAlter : Wertung
  /-- § 22: seit langem bestehender inländischer Wohnsitz. -/
  langerInlandswohnsitz : Wertung
  /-- § 22: andere schwerwiegende Gründe in den persönlichen Verhältnissen. -/
  andereGruende : Wertung

/-- § 19a: „nur zulässig, wenn“ eine der drei Alternativen des Abs 1 vorliegt. `inAbwesenheit` steht für die Auslieferung zur
    Vollstreckung eines Abwesenheitsurteils. Fehlen alle drei, steht das Hindernis nur bei verneinter Zusicherung (Abs 2) fest;
    sonst `offen` (Lesart).
    @key 10002441/p19a/abs1/satz1, 10002441/p19a/abs1/z1, 10002441/p19a/abs1/z2, 10002441/p19a/abs1/z3/satz1, 10002441/p19a/abs1/z3/lita, 10002441/p19a/abs1/z3/litb, 10002441/p19a/abs2 -/
def abwesenheitHindernis (inAbwesenheit : Bool) (z1 z2 z3 zusicherung : Wertung) : Wertung :=
  if inAbwesenheit then und (nicht (oder z1 (oder z2 z3))) (oder (nicht zusicherung) offen) else nein

/-- § 11 Abs 1 bis 3: Ist kein Grundfall festgestellt, hilft nur die Zusatzauslieferung nach Abs 3, die im Ermessen steht
    (`offen`). Bei der Verfolgung bleibt eine nicht vorsätzliche Tat ein Hindernis.
    @key 10002441/p11/abs3 -/
def tatbestandHindernis (f : Fall) : Wertung :=
  if f.zurVerfolgung then
    if verfolgungFestgestellt f.verfolgung then nein
    else if f.verfolgung.vorsaetzlich then oder (nicht f.zusatzZuGrundfall) offen else ja
  else
    if vollstreckungFestgestellt f.vollstreckung then nein else oder (nicht f.zusatzZuGrundfall) offen

/-- § 16 Abs 1 bis 3: Die österreichische Gerichtsbarkeit ist ein Hindernis, wenn keine Ausnahme des Abs 2 greift, bei
    Aburteilung oder Außerverfolgungsetzung im Inland, und im Fall der Z 2 bei erheblicher Schlechterstellung. Liegen Z 1 und
    Z 2 zugleich vor, lässt der Text offen, ob noch ‚der Fall der Z 2‘ vorliegt: Nach dem Wortlaut sperrt die Schlechterstellung
    auch dann; nach der anderen Lesart trägt Z 1 die Auslieferung. Das Modell gibt dann `offen`.
    @key 10002441/p16/abs1, 10002441/p16/abs2/satz1, 10002441/p16/abs2/z1, 10002441/p16/abs2/z2, 10002441/p16/abs3/satz1, 10002441/p16/abs3/satz2 -/
def gerichtsbarkeitHindernis (f : Fall) : Wertung :=
  und f.inlaendischeGerichtsbarkeit
    (oder (nicht (oder f.inlaendischStellvertretend f.inlaendischVorzugErsuchend))
      (oder f.inlaendischRechtskraft
        (und f.inlaendischVorzugErsuchend
          (und f.erheblichSchlechterGestellt (oder (nicht f.inlaendischStellvertretend) offen)))))

/-- § 14 Z 1 und Z 2, mit der Ausnahme „es sei denn … überwiegt“.
    @key 10002441/p14/t1/satz1, 10002441/p14/z1, 10002441/p14/z2 -/
def politischHindernis (f : Fall) : Wertung :=
  oder f.politischeHandlung (und f.politischeBeweggruende (nicht f.kriminellerCharakterUeberwiegt))

/-- § 20 Abs 1 und 2: Bei der Verfolgung ist eine angedrohte Todesstrafe ohne Gewährleistung ein Hindernis, bei der
    Vollstreckung eine verhängte Todesstrafe immer.
    @key 10002441/p20/abs1, 10002441/p20/abs2 -/
def todesstrafeHindernis (f : Fall) : Wertung :=
  if f.zurVerfolgung then und (ofBool f.todesstrafe) (nicht f.todesstrafeZugesichert) else ofBool f.todesstrafe

/-- § 20 Abs 3: Abs 1 und 2 gelten sinngemäß für Strafen, die Art. 3 EMRK nicht entsprechen. Bei der Vollstreckung ist eine
    solche Strafe ein Hindernis. Bei der Verfolgung ist sie ohne Gewährleistung ein Hindernis; mit Gewährleistung `offen`,
    weil der Text nur ‚sinngemäß‘ sagt und nicht eindeutig ist, ob eine Zusicherung hier so wirkt wie in Abs 1. Liegt die
    Strafe vor, ist das Ergebnis nie ‚kein Hindernis‘.
    @key 10002441/p20/abs3 -/
def art3StrafeHindernis (f : Fall) : Wertung :=
  if f.zurVerfolgung then und f.strafeWidrigArt3 (oder (nicht f.art3StrafeZugesichert) offen) else f.strafeWidrigArt3

/-- § 12 Abs 1: österreichische Staatsbürger.
    @key 10002441/p12/t1/satz1
    @nicht-modelliert 10002441/p12/abs2: Zurückstellung eines nur vorläufig übergebenen Österreichers ist keine Auslieferung im Sinn dieses Moduls. -/
def staatsbuergerHindernis (f : Fall) : Wertung := ofBool f.oesterreicher

/-- Die einzelnen Hindernisse. Ein `ja` ist ein Hindernis, das mit Sicherheit vorliegt; `offen` ist eine Frage, die die Eingaben
    nicht entscheiden; `nein` ist: dieses Hindernis liegt nicht vor.
    @key 10002441/p2/t1, 10002441/p3/abs1, 10002441/p15/t1/satz1, 10002441/p15/z1, 10002441/p15/z2, 10002441/p15/s1, 10002441/p17/t1, 10002441/p17a/t1, 10002441/p18/t1, 10002441/p19/t1/satz1, 10002441/p19/z1, 10002441/p19/z2, 10002441/p19/z3, 10002441/p21/t1, 10002441/p22/t1
    @nicht-modelliert 10002441/p3/abs2/satz1, 10002441/p3/abs2/satz2, 10002441/p3/abs4: Regeln für österreichische Ersuchen und Zusicherungen an andere Staaten; das Modul rechnet nur eingehende Ersuchen.
    @nicht-modelliert 10002441/p3/abs3: Einholung einer Auskunft bei zweifelhafter Gegenseitigkeit: Verfahrensschritt ohne eigene Folge für das Ergebnis; das Zweifelhafte ist die offene Eingabe. -/
def hindernisse (f : Fall) : List Wertung :=
  [ tatbestandHindernis f,
    f.oeffentlicheOrdnungVerletzt,
    f.gegenseitigkeitNichtGewaehrleistet,
    gerichtsbarkeitHindernis f,
    staatsbuergerHindernis f,
    politischHindernis f,
    oder f.ausschliesslichMilitaerisch f.ausschliesslichFiskalisch,
    und (und f.gleicheTat f.anerkennungPflicht) f.sanktionErledigt,
    f.verjaehrt,
    und (und f.p17aVoraussetzungen (nicht f.anerkennungPflicht)) offen,
    oder f.verletzungArt3Art6 (oder f.vollstreckungArt3 f.verfolgungAusGrund),
    abwesenheitHindernis (!f.zurVerfolgung && f.inAbwesenheitFreiheitsentziehend) f.kenntnisDerLadung f.verteidigerVertreten
      f.verzichtOderVersaeumnis f.zusicherungNeudurchfuehrung,
    todesstrafeHindernis f,
    art3StrafeHindernis f,
    ofBool (f.unmuendigNachOesterreich || f.unmuendigNachErsuchen),
    und f.offenbarUnverhaeltnismaessigHart
      (oder f.jugendlichesAlter (oder f.langerInlandswohnsitz f.andereGruende)) ]

/-- Ergebnis der Zulässigkeit. `keinHindernisHier` heißt nur: keines der hier modellierten Hindernisse liegt vor. -/
inductive Zulaessigkeit where
  /-- Ein Hindernis liegt mit Sicherheit vor. -/
  | unzulaessig
  /-- Kein Hindernis liegt sicher vor, aber eine Wertung ist offen. -/
  | offen
  /-- Keines der modellierten Hindernisse liegt vor (nicht: die Auslieferung ist insgesamt zulässig). -/
  | keinHindernisHier
  /-- Der Stichtag liegt vor dem Inkrafttreten der Fassung von § 17 (1. 11. 2025), ein zwischenstaatlicher Vertrag geht vor (§ 1),
      oder die Übergabe richtet sich nach EU-JZG oder INVÜG; das Modell sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Inkrafttreten der Fassung von § 17 (RIS: seit 1. 11. 2025); für frühere Stichtage gibt das Modul keine Auskunft. -/
def inkrafttreten17 : Datum := ⟨2025, 11, 1⟩

/-- Ob für den ersuchenden Staat das ARHG anzuwenden ist. -/
inductive Anwendbarkeit where
  /-- Das ARHG gilt. -/
  | arhg
  /-- Die Übergabe richtet sich nach EU-JZG oder INVÜG. -/
  | anderesRecht
  /-- Die Tatdaten fehlen: offen, welches Recht gilt. -/
  | tatdatenFehlen
  deriving DecidableEq, Repr

/-- § 7 Abs 2 INVÜG (Island, Norwegen) und § 139 Abs 4 EU-JZG (Mitgliedstaaten): Taten, die zumindest teilweise vor dem
    7. August 2002 liegen, führen zum ARHG. Für Island und Norwegen rechnet `INVUEG.Uebergabe.anwendung`. -/
def anwendbarkeit (f : Fall) : Anwendbarkeit :=
  match f.staat with
  | .andererStaat => .arhg
  | .vereinigtesKoenigreich => .anderesRecht
  | .islandOderNorwegen =>
    match INVUEG.Uebergabe.anwendung .island f.tatdaten with
    | .arhgGilt => .arhg
    | .invuegGilt => .anderesRecht
    | .nichtGeklaert => .tatdatenFehlen
  | .euMitgliedstaat =>
    if f.tatdaten.isEmpty then .tatdatenFehlen
    else if f.tatdaten.any (fun d => Datum.lt d INVUEG.Uebergabe.stichtag) then .arhg
    else .anderesRecht

/-- Ob § 12 ARHG auch dort gilt, wo die Übergabe sonst nach dem INVÜG läuft (§ 2 Abs 2 Satz 2 INVÜG). -/
def inlaenderNachInvueg (f : Fall) : Bool :=
  f.oesterreicher && (f.staat == .islandOderNorwegen || f.staat == .vereinigtesKoenigreich)

/-- Feststehend schlägt offen: ein `ja` unter den Hindernissen entscheidet ‚unzulässig‘, auch wenn andere Wertungen offen sind.
    Vor dem Stichtag, den die Fassung nicht abdeckt, und bei vorrangigem Vertrag gibt es keine Auskunft (`nichtGeregelt`). Danach
    entscheidet der ersuchende Staat (§ 1, § 2 Abs 2 INVÜG, § 7 Abs 2 INVÜG, § 139 Abs 4 EU-JZG).
    @key 10002441/p1/t1 -/
def zulaessigkeit (f : Fall) : Zulaessigkeit :=
  if Datum.lt f.stichtag inkrafttreten17 || f.vorrangVertrag then .nichtGeregelt
  else if inlaenderNachInvueg f then .unzulaessig
  else match anwendbarkeit f with
    | .anderesRecht => .nichtGeregelt
    | .tatdatenFehlen => .offen
    | .arhg =>
      if (hindernisse f).contains ja then .unzulaessig
      else if (hindernisse f).contains offen then .offen
      else .keinHindernisHier

/-! ## Muster und Beispiele

Die Voreinstellungen stehen nur hier, als Beispiel: eine Person mit 24 Monaten Höchstmaß in beiden Rechtsordnungen, vorsätzlich,
keine Vollstreckung, kein Hindernis. -/

/-- Muster: eine vorsätzliche Tat mit 24 Monaten Höchstmaß, kein Hindernis (nur für Beispiele). -/
def musterFall : Fall :=
  { stichtag := ⟨2026, 12, 31⟩,
    vorrangVertrag := false,
    staat := .andererStaat, tatdaten := [],
    oeffentlicheOrdnungVerletzt := nein,
    gegenseitigkeitNichtGewaehrleistet := nein,
    inlaendischeGerichtsbarkeit := nein, inlaendischStellvertretend := nein, inlaendischVorzugErsuchend := nein,
    erheblichSchlechterGestellt := nein, inlaendischRechtskraft := nein, zusatzZuGrundfall := nein, p17aVoraussetzungen := nein,
    zusicherungNeudurchfuehrung := nein,
    zurVerfolgung := true,
    verfolgung := { ersuchenderStaatMonate := 24, oesterreichMonate := 24, vorsaetzlich := true },
    vollstreckung := { wegenVerfolgbarerHandlung := false, restSummeVolleMonate := 0 },
    oesterreicher := false,
    politischeHandlung := nein, politischeBeweggruende := nein, kriminellerCharakterUeberwiegt := nein,
    ausschliesslichMilitaerisch := nein, ausschliesslichFiskalisch := nein,
    gleicheTat := nein, anerkennungPflicht := nein, sanktionErledigt := nein,
    verjaehrt := nein,
    verletzungArt3Art6 := nein, vollstreckungArt3 := nein, verfolgungAusGrund := nein,
    inAbwesenheitFreiheitsentziehend := false, kenntnisDerLadung := nein,
    verteidigerVertreten := nein, verzichtOderVersaeumnis := nein,
    todesstrafe := false, todesstrafeZugesichert := nein, strafeWidrigArt3 := nein, art3StrafeZugesichert := nein,
    unmuendigNachOesterreich := false, unmuendigNachErsuchen := false,
    offenbarUnverhaeltnismaessigHart := nein, jugendlichesAlter := nein,
    langerInlandswohnsitz := nein, andereGruende := nein }

/-- **Beispiel (Nicht-Leerheit, Ergebnis `keinHindernisHier`):** Das Muster hat kein modelliertes Hindernis. -/
theorem beispiel_keinHindernisHier : zulaessigkeit musterFall = .keinHindernisHier := by decide

/-- **Beispiel (`unzulaessig`):** ein österreichischer Staatsbürger wird nach § 12 Abs 1 nicht ausgeliefert. -/
theorem beispiel_staatsbuerger : zulaessigkeit { musterFall with oesterreicher := true } = .unzulaessig := by decide

/-- **Beispiel (`nichtGeregelt`):** ein Stichtag vor 1. 11. 2025 ist nicht Gegenstand des Modells. -/
theorem beispiel_vor_fassung17 : zulaessigkeit { musterFall with stichtag := ⟨2025, 10, 31⟩ } = .nichtGeregelt := by decide

/-- **Beispiel (Vollstreckung mit einem Monat Rest):** ohne Verfolgung zählt nur die Vollstreckung; ein Monat genügt nicht. -/
theorem beispiel_vollstreckung_ein_monat :
    zulaessigkeit { musterFall with zurVerfolgung := false, vollstreckung := { wegenVerfolgbarerHandlung := true, restSummeVolleMonate := 1 } } = .unzulaessig := by
  decide

/-- **Beispiel (EU-Mitgliedstaat):** Für das Ersuchen eines Mitgliedstaats sagt das Modell auch bei einem österreichischen
    Staatsbürger nichts. -/
theorem beispiel_eu_haftbefehl :
    zulaessigkeit { musterFall with oesterreicher := true, staat := .euMitgliedstaat, tatdaten := [⟨2020, 1, 1⟩] } = .nichtGeregelt := by
  decide

/-- **Beispiel (§ 16 Abs 1):** eine Tat unter der österreichischen Gerichtsbarkeit ist ein Hindernis; mit einer Ausnahme nach Abs 2 nicht. -/
theorem beispiel_gerichtsbarkeit :
    zulaessigkeit { musterFall with inlaendischeGerichtsbarkeit := ja } = .unzulaessig ∧
    zulaessigkeit { musterFall with inlaendischeGerichtsbarkeit := ja, inlaendischStellvertretend := ja } = .keinHindernisHier := by
  decide

/-- **Beispiel (`offen`):** die Verjährung ist offen, kein anderes Hindernis steht fest. -/
theorem beispiel_verjaehrt_offen : zulaessigkeit { musterFall with verjaehrt := offen } = .offen := by decide

/-- **Beispiel (feststehend schlägt offen):** ein sicheres Hindernis entscheidet, auch wenn die Verjährung offen ist. -/
theorem beispiel_feststehend_schlaegt_offen :
    zulaessigkeit { musterFall with verjaehrt := offen, oesterreicher := true } = .unzulaessig := by decide

/-- **Grenze § 11 Abs 1 (12 Monate):** genau ein Jahr genügt nicht, 13 Monate genügen. -/
theorem beispiel_grenze_zwoelf_monate :
    verfolgungFestgestellt { ersuchenderStaatMonate := 12, oesterreichMonate := 24, vorsaetzlich := true } = false ∧
    verfolgungFestgestellt { ersuchenderStaatMonate := 13, oesterreichMonate := 13, vorsaetzlich := true } = true := by
  decide

/-- **Satz (Grenzfall § 11 Abs 1):** Ist das Höchstmaß nach österreichischem Recht höchstens ein Jahr, ist die Verfolgung nicht
    festgestellt, gleich welches Höchstmaß der ersuchende Staat vorsieht. -/
theorem verfolgung_leichte_strafe_nein (f : Verfolgungsfall) (h : f.oesterreichMonate ≤ 12) :
    verfolgungFestgestellt f = false := by
  have hn : ¬ (12 < f.oesterreichMonate) := by omega
  simp [verfolgungFestgestellt, hn]

/-- **Grenze § 11 Abs 2 (vier Monate, zusammengerechnet):** drei Monate reichen nicht, vier Monate schon. -/
theorem beispiel_grenze_vier_monate :
    vollstreckungFestgestellt { wegenVerfolgbarerHandlung := true, restSummeVolleMonate := 3 } = false ∧
    vollstreckungFestgestellt { wegenVerfolgbarerHandlung := true, restSummeVolleMonate := 4 } = true := by
  decide

/-- **Satz (Abwesenheitsurteil, § 19a):** Das Hindernis steht genau dann fest, wenn alle drei Alternativen des Abs 1 und die
    Zusicherung des Abs 2 verneint sind. -/
theorem abwesenheit_hindernis_nur_ohne_alternative (z1 z2 z3 zus : Wertung) :
    abwesenheitHindernis true z1 z2 z3 zus = ja ↔ (z1 = nein ∧ z2 = nein ∧ z3 = nein ∧ zus = nein) := by
  cases z1 <;> cases z2 <;> cases z3 <;> cases zus <;> decide

/-- **Beispiele (§ 19a):** eine offene Alternative oder eine erteilte Zusicherung ergibt `offen`, eine bejahte Alternative `nein`. -/
theorem beispiel_abwesenheit_offen :
    abwesenheitHindernis true nein nein offen nein = offen ∧ abwesenheitHindernis true nein nein nein ja = offen ∧
    abwesenheitHindernis true ja nein nein nein = nein := by
  decide

/-- **Beispiel (§ 19a nur bei Vollstreckung):** Bei der Auslieferung zur Verfolgung ist das Abwesenheitsurteil kein Hindernis. -/
theorem beispiel_abwesenheit_verfolgung :
    zulaessigkeit { musterFall with inAbwesenheitFreiheitsentziehend := true } = .keinHindernisHier := by decide

/-- **Beispiele (§ 16 Abs 3 Satz 2):** Schlechterstellung sperrt im Fall der Z 2, nicht im Fall der Z 1. -/
theorem beispiel_schlechterstellung :
    zulaessigkeit { musterFall with
        inlaendischeGerichtsbarkeit := ja, inlaendischVorzugErsuchend := ja, erheblichSchlechterGestellt := ja } = .unzulaessig ∧
    zulaessigkeit { musterFall with inlaendischeGerichtsbarkeit := ja, inlaendischVorzugErsuchend := ja } = .keinHindernisHier ∧
    zulaessigkeit { musterFall with
        inlaendischeGerichtsbarkeit := ja, inlaendischStellvertretend := ja, erheblichSchlechterGestellt := ja } = .keinHindernisHier ∧
    zulaessigkeit { musterFall with
        inlaendischeGerichtsbarkeit := ja, inlaendischStellvertretend := ja, inlaendischVorzugErsuchend := ja,
        erheblichSchlechterGestellt := ja } = .offen ∧
    zulaessigkeit { musterFall with
        inlaendischeGerichtsbarkeit := ja, inlaendischStellvertretend := offen, inlaendischVorzugErsuchend := ja,
        erheblichSchlechterGestellt := ja } = .offen := by
  decide

/-- **Beispiele (§ 11 Abs 3 und § 17a, Ermessen):** Eine leichte Zusatztat und ein Fall des § 17a sind `offen`. -/
theorem beispiel_ermessen :
    zulaessigkeit { musterFall with verfolgung := ⟨12, 12, true⟩, zusatzZuGrundfall := ja } = .offen ∧
    zulaessigkeit { musterFall with verfolgung := ⟨12, 12, true⟩ } = .unzulaessig ∧
    zulaessigkeit { musterFall with p17aVoraussetzungen := ja } = .offen := by
  decide

/-- **Rechtsprechungssatz (RS0111531, OGH 11 Os 139/98, ECLI:AT:OGH0002:1998:0110OS00139.98.1215.000):** Die Härtegründe des § 22
    sperren nach diesem Gesetz; geht das Europäische Auslieferungsübereinkommen vor (`vorrangVertrag`), trifft das Modell daraus
    kein ‚unzulässig‘. -/
theorem rechtsprechung_haertefall_uebereinkommen :
    zulaessigkeit { musterFall with offenbarUnverhaeltnismaessigHart := ja, langerInlandswohnsitz := ja } = .unzulaessig ∧
    zulaessigkeit { musterFall with
        offenbarUnverhaeltnismaessigHart := ja, langerInlandswohnsitz := ja, vorrangVertrag := true } = .nichtGeregelt := by
  decide

/-- **Satz (§ 11 Abs 1):** Ist das Höchstmaß nach dem Recht des ersuchenden Staates höchstens ein Jahr, ist die Verfolgung nicht
    festgestellt. -/
theorem verfolgung_leichte_strafe_ersuchend_nein (f : Verfolgungsfall) (h : f.ersuchenderStaatMonate ≤ 12) :
    verfolgungFestgestellt f = false := by
  have hn : ¬ (12 < f.ersuchenderStaatMonate) := by omega
  simp [verfolgungFestgestellt, hn]

/-- **Beispiel (§ 2 und § 3 Abs 1):** eine Verletzung der öffentlichen Ordnung ist ein Hindernis; eine offene Gegenseitigkeit ist `offen`. -/
theorem beispiel_ordre_public_gegenseitigkeit :
    zulaessigkeit { musterFall with oeffentlicheOrdnungVerletzt := ja } = .unzulaessig ∧
    zulaessigkeit { musterFall with gegenseitigkeitNichtGewaehrleistet := offen } = .offen := by
  decide

/-- **Beispiel (§ 14 Z 2, Ausnahme):** politische Beweggründe, aber der kriminelle Charakter überwiegt: kein Hindernis. -/
theorem beispiel_politisch_ausnahme :
    politischHindernis { musterFall with politischeBeweggruende := ja, kriminellerCharakterUeberwiegt := ja } = nein ∧
    politischHindernis { musterFall with politischeBeweggruende := ja, kriminellerCharakterUeberwiegt := nein } = ja := by
  decide

/-- **Satz (ARHG und INVÜG zusammen):** Für Island und Norwegen ohne österreichische Staatsbürgerschaft sagt dieses Modul nichts,
    solange das INVÜG gilt, also die Taten ab dem 7. August 2002 liegen. -/
theorem island_invueg_gilt_nichts (f : Fall) (hs : f.staat = .islandOderNorwegen) (ho : f.oesterreicher = false)
    (h : INVUEG.Uebergabe.anwendung .island f.tatdaten = .invuegGilt) : zulaessigkeit f = .nichtGeregelt := by
  simp [zulaessigkeit, anwendbarkeit, inlaenderNachInvueg, hs, ho, h]

/-- **Satz (ARHG und INVÜG zusammen):** Gilt nach § 7 Abs 2 INVÜG das ARHG, so ist das Ergebnis dasselbe wie für einen anderen
    Staat, wenn die Person nicht österreichischer Staatsbürger ist. -/
theorem island_alte_tat_wie_anderer_staat (f : Fall) (hs : f.staat = .islandOderNorwegen) (ho : f.oesterreicher = false)
    (h : INVUEG.Uebergabe.anwendung .island f.tatdaten = .arhgGilt) :
    zulaessigkeit f = zulaessigkeit { f with staat := .andererStaat } := by
  simp [zulaessigkeit, anwendbarkeit, inlaenderNachInvueg, hs, ho, h, hindernisse, tatbestandHindernis,
    gerichtsbarkeitHindernis, staatsbuergerHindernis, politischHindernis, todesstrafeHindernis, art3StrafeHindernis]

/-- **Beispiele (ersuchender Staat):** Norwegen mit 12 Monaten Höchstmaß und Tat 2025: keine Auskunft statt ‚unzulässig‘; Tat
    am 6. August 2002: das ARHG, § 11 sperrt; am 7. August: wieder keine Auskunft; ohne Tatdaten offen. Vereinigtes Königreich:
    keine Auskunft, auch bei alter Tat; EU-Staat mit alter Tat: das ARHG. -/
theorem beispiele_staat :
    zulaessigkeit { musterFall with staat := .islandOderNorwegen, tatdaten := [⟨2025, 1, 1⟩], verfolgung := ⟨12, 24, true⟩ } = .nichtGeregelt ∧
    zulaessigkeit { musterFall with staat := .islandOderNorwegen, tatdaten := [⟨2002, 8, 6⟩], verfolgung := ⟨12, 24, true⟩ } = .unzulaessig ∧
    zulaessigkeit { musterFall with staat := .islandOderNorwegen, tatdaten := [⟨2002, 8, 7⟩] } = .nichtGeregelt ∧
    zulaessigkeit { musterFall with staat := .islandOderNorwegen } = .offen ∧
    zulaessigkeit { musterFall with staat := .vereinigtesKoenigreich, tatdaten := [⟨2000, 1, 1⟩] } = .nichtGeregelt ∧
    zulaessigkeit { musterFall with staat := .euMitgliedstaat, tatdaten := [⟨2002, 8, 6⟩] } = .keinHindernisHier ∧
    zulaessigkeit { musterFall with staat := .euMitgliedstaat, tatdaten := [⟨2002, 8, 7⟩] } = .nichtGeregelt ∧
    zulaessigkeit { musterFall with staat := .euMitgliedstaat, tatdaten := [⟨2003, 1, 1⟩, ⟨2001, 1, 1⟩], oesterreicher := true } = .unzulaessig ∧
    zulaessigkeit { musterFall with staat := .euMitgliedstaat } = .offen := by
  decide

/-- **Beispiele (§ 2 Abs 2 INVÜG):** Österreichische Staatsbürger werden an Island, Norwegen und das Vereinigte Königreich auch bei
    neuen Taten nicht übergeben; ein Vertrag, der vorgeht, lässt das offen für sich. -/
theorem beispiele_inlaender_invueg :
    zulaessigkeit { musterFall with staat := .islandOderNorwegen, tatdaten := [⟨2025, 1, 1⟩], oesterreicher := true } = .unzulaessig ∧
    zulaessigkeit { musterFall with staat := .vereinigtesKoenigreich, oesterreicher := true } = .unzulaessig ∧
    zulaessigkeit { musterFall with staat := .vereinigtesKoenigreich, oesterreicher := true, vorrangVertrag := true } = .nichtGeregelt := by
  decide

/-- **Beispiele (§ 20 Abs 1 und 2):** Verfolgung ohne und mit Gewährleistung; Vollstreckung auch mit Gewährleistung. -/
theorem beispiele_todesstrafe :
    zulaessigkeit { musterFall with todesstrafe := true } = .unzulaessig ∧
    zulaessigkeit { musterFall with todesstrafe := true, todesstrafeZugesichert := offen } = .offen ∧
    zulaessigkeit { musterFall with todesstrafe := true, todesstrafeZugesichert := ja } = .keinHindernisHier ∧
    zulaessigkeit { musterFall with
        zurVerfolgung := false, vollstreckung := ⟨true, 12⟩, todesstrafe := true, todesstrafeZugesichert := ja } = .unzulaessig := by
  decide

/-- **Beispiele (§ 20 Abs 3):** ohne Gewährleistung ein Hindernis, mit Gewährleistung offen; bei der Vollstreckung ein Hindernis. -/
theorem beispiele_art3_strafe :
    zulaessigkeit { musterFall with strafeWidrigArt3 := ja } = .unzulaessig ∧
    zulaessigkeit { musterFall with strafeWidrigArt3 := ja, art3StrafeZugesichert := ja } = .offen ∧
    zulaessigkeit { musterFall with strafeWidrigArt3 := offen } = .offen ∧
    zulaessigkeit { musterFall with
        zurVerfolgung := false, vollstreckung := ⟨true, 12⟩, strafeWidrigArt3 := ja, art3StrafeZugesichert := ja } = .unzulaessig := by
  decide

/-- **Satz (§ 20 Abs 3):** Droht eine Art.-3-widrige Strafe, gibt das Modul nie ‚kein Hindernis‘ aus. -/
theorem art3_strafe_nie_kein_hindernis (f : Fall) (h : f.strafeWidrigArt3 = ja) : art3StrafeHindernis f ≠ nein := by
  unfold art3StrafeHindernis
  cases f.zurVerfolgung <;> cases hz : f.art3StrafeZugesichert <;> simp [h, und, oder, nicht]

/-- Jedes Hindernis eines mehrgliedrigen Grundes wirkt für sich; der Stichtag des Inkrafttretens ist erfasst. -/
theorem beispiele_hindernis_glieder :
    zulaessigkeit { musterFall with verletzungArt3Art6 := .ja } = .unzulaessig ∧
    zulaessigkeit { musterFall with vollstreckungArt3 := .ja } = .unzulaessig ∧
    zulaessigkeit { musterFall with verfolgungAusGrund := .ja } = .unzulaessig ∧
    zulaessigkeit { musterFall with unmuendigNachOesterreich := true } = .unzulaessig ∧
    zulaessigkeit { musterFall with unmuendigNachErsuchen := true } = .unzulaessig ∧
    zulaessigkeit { musterFall with jugendlichesAlter := .ja } = .keinHindernisHier ∧
    zulaessigkeit { musterFall with stichtag := ⟨2025, 11, 1⟩ } = .keinHindernisHier := by decide +kernel

/-- Politische und militärische Taten wirken für sich; die dreiteilige Ne-bis-in-idem-Schranke braucht alle drei Glieder. -/
theorem beispiele_politisch_und_erledigt :
    zulaessigkeit { musterFall with politischeHandlung := .ja } = .unzulaessig ∧
    zulaessigkeit { musterFall with ausschliesslichMilitaerisch := .ja } = .unzulaessig ∧
    zulaessigkeit { musterFall with gleicheTat := .ja, anerkennungPflicht := .ja } = .keinHindernisHier ∧
    zulaessigkeit { musterFall with anerkennungPflicht := .ja, sanktionErledigt := .ja } = .keinHindernisHier ∧
    zulaessigkeit { musterFall with gleicheTat := .ja, sanktionErledigt := .ja } = .keinHindernisHier ∧
    zulaessigkeit { musterFall with gleicheTat := .ja, anerkennungPflicht := .ja, sanktionErledigt := .ja } = .unzulaessig := by
  decide +kernel

end AustrianLawLean.ARHG.Auslieferung
