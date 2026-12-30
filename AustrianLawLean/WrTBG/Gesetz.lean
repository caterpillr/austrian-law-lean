import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Tagesbetreuungsgesetz – WrTBG (Einordnung, Bewilligung, Anzeige, Sprachstand, Datenaufbewahrung, Höchststrafe)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Gesetzesnummer 20000265, abgerufen am 28. Dezember 2026 (Stand 29. Dezember 2026).
Dokumentnummern (LWI…): § 1 LWI40012541 (ab 3. 3. 2018; frühere Fassung ab 23. 10. 2010, nicht verglichen), § 1a LWI40015666
(ab 10. 12. 2022), § 3 LWI40015668 (ab 10. 12. 2022), § 4 LWI40012544 (ab 3. 3. 2018), § 7a LWI40016943 (ab 22. 10. 2024),
§ 8 LWI40016944 (ab 22. 10. 2024), § 12 LWI40005006 (ab 23. 10. 2010; Abs 2 mit Wirksamkeit vom 1. 1. 2002).

Modelliert: § 1 Abs 1 (Tageskind), § 3 Abs 1 bis 3 (Bewilligung), § 4 Abs 1 Satz 1 (Anzeige bei Beendigung), § 1a Abs 3
(Sprachstandsfeststellung bei Eintritt mit vier Jahren), § 7a Abs 9 (Aufbewahrung der Daten zur Inklusion), § 8 Abs 1 mit
§ 12 Abs 2 (Höchstbetrag der Verwaltungsstrafe).

Nicht modelliert: § 1a Abs 1 und 2 (Bildungsrahmen), § 1b (Gespräche), § 1c (Kinderschutzkonzept und Fortbildung), § 2
(Ziele), § 3a (Sonderauskünfte), § 3b (Widerruf; die Fristen setzt die Behörde fest), die Anzeige sonstiger Veränderungen und von Insolvenzeröffnungsverfahren nach § 4 Abs 1 und § 4 Abs 2 (Meldepflicht bei Verdacht),
§ 5 (Verordnung), § 6 (Antrag und Unterlagen), § 6a (Inklusion; die Fristen von 14 Tagen und drei Monaten und ihre
Verschiebung sind nicht gerechnet), § 7 (Aufsicht), § 7a Abs 1 bis 8 (Datenverarbeitung), § 9 (Abgabenbefreiung), § 10
(Vollziehung), § 11 (Übergang: die Bewilligungsfrist von 2002 und die Frist 31. 12. 2023 für Konzepte sind abgelaufen) und die
Anlagen 1 bis 4 (Leitfäden; ein Katalog im Sinn von AGENTS.md, Abschnitt 1).

## Geltungsbeginn

`einordnung`, `bewilligungAm` und `anzeigepflichtAm` geben `offen` zurück, wenn der Stichtag vor dem Beginn der modellierten
Fassung liegt (`einordnung` vor 3. 3. 2018, `bewilligungAm` vor 10. 12. 2022, `anzeigepflichtAm` vor 3. 3. 2018). Die frühere
Fassung von § 1 und § 4 (ab 23. 10. 2010) und die von § 1a und § 3 (vor 10. 12. 2022) sind nicht verglichen. § 7a Abs 9 gilt in der
Fassung ab 22. 10. 2024. Die Höchststrafe des § 8 Abs 1 beträgt seit 1. 1. 2002 2 100 Euro (§ 12 Abs 2); vor 2002 ist sie in
Schilling angegeben und hier nicht umgerechnet.

## Rechtsprechung

Abgefragt am 28. Dezember 2026: `judikatur "TagesbetreuungsG Wr 2016"`: Vwgh 0 Treffer, Lvwg 2 Treffer, Vfgh 0, Justiz 0.
Lvwg Wien VGW-101/042/13222/2018-26 (ECLI:AT:LVWGWI:2019:VGW.101.042.13222.2018.26, 28. November 2019) ist ein Antrag an den
Verfassungsgerichtshof auf Aufhebung des § 5 Z 3 des Gesetzes 2016 und der Verordnung zur Lehrplangenehmigung. Er legt keine
modellierte Stelle aus; zu § 1, § 3, § 4, § 1a Abs 3, § 7a Abs 9 und § 8 ist kein Rechtssatz gefunden. Der zweite Treffer
(Lvwg, zu § 5 Abs 2 Z 3) betrifft ebenfalls keine modellierte Stelle.

## Befunde

* Die Einordnung als Tagesbetreuung hängt an Tatsachen (entgeltlich, Verwandtschaft, Kindergarten, Pflichtschule, Alter) und
  an Wertungen (regelmäßig, für einen Teil des Tages). Eine feststehende Tatsache schlägt eine offene Wertung.
* Die Frist des § 1a Abs 3 für Kinder, die mit vier Jahren eintreten, endet am 31. Oktober des Kindergartenjahres. Wer nach
  diesem Tag eintritt, für den nennt dieser Satz keine Frist: das Ergebnis ist `offen` (Beispiel). Die letzte Feststellung vor dem
  Schuleintritt am Ende des letzten Kindergartenjahres ist nicht gerechnet. Der 31. Oktober 2026 ist ein Samstag; eine
  Verschiebung ist nicht gerechnet.
* § 8 Abs 1 nennt einen Höchstbetrag („bis zu“): Die Strafe darf 2 100 Euro nicht übersteigen; sie ist keine feste Summe.
-/

-- Modultabelle: § 1 Abs 1, § 1a Abs 3, § 3 Abs 1 bis 3, § 4 Abs 1, § 7a Abs 9, § 8 Abs 1, § 12 Abs 2 WrTBG | `wrTBG_ausschluss_schlaegt_offen`

namespace AustrianLawLean.WrTBG.Gesetz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Eine Wertung im Sinn von `Grundlagen.Wertung.Wertung`. -/
abbrev W := Grundlagen.Wertung.Wertung

/-- Gilt die Regel für den Stichtag? Vor dem Beginn der Fassung `offen`, sonst das Ergebnis `w`. -/
def vorFassung (ab stichtag : Grundlagen.Datum) (w : W) : W :=
  if Grundlagen.Datum.lt stichtag ab then .offen else w

/-- Ergebnis der Einordnung nach § 1 Abs 1. -/
inductive Einordnung where
  /-- Tagesbetreuung im Sinn des Gesetzes. -/
  | tagesbetreuung
  /-- Keine Tagesbetreuung: eine Tatsache schließt sie aus oder die Wertung verneint sie. -/
  | keineTagesbetreuung
  /-- Nicht entschieden: eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Kern des § 1 Abs 1 (Fassung ab 3. 3. 2018): Tagesbetreuung ist die entgeltliche und regelmäßige Betreuung von
    Minderjährigen bis zum vollendeten 16. Lebensjahr für einen Teil des Tages. Keine Tagesbetreuung ist sie, wenn eine der in Z 1
    genannten Personen betreut (bis zum dritten Grad Verwandte oder Verschwägerte, in eingetragener Partnerschaft lebende Person,
    Wahleltern oder andere mit Pflege und Erziehung betraute Personen: `ausgenommenePerson`), wenn sie unter das Wiener
    Kindergartengesetz fällt (Z 2: `wkgg`), wenn es um öffentliche Übungskindergärten oder Übungshorte geht (Z 3:
    `uebungseinrichtung`) oder um öffentliche Pflichtschulen oder Schülerheime (Z 4: `pflichtschule`). Nur diese letzte Ausnahme
    nimmt das Gesetz zurück, wenn die Betreuung im Auftrag der Stadt Wien an einer öffentlichen Pflichtschule erfolgt
    (`imAuftragWien`; für ein Schülerheim ist das `false`). Lesart: Die vier Ziffern gelten nebeneinander, obwohl zwischen Z 3 und
    Z 4 ‚oder‘ steht. Die Tatsachen schließen zuerst aus, danach entscheiden die Wertungen „regelmäßig“ und „für einen Teil des
    Tages“ (Lesart).

    @key 20000265/p1/abs1 -/
def einordnungKern (geb stichtag : Grundlagen.Datum) (entgeltlich ausgenommenePerson wkgg uebungseinrichtung pflichtschule imAuftragWien : Bool)
    (regelmaessig teilDesTages : W) : Einordnung :=
  if !entgeltlich || ausgenommenePerson || wkgg || uebungseinrichtung || (pflichtschule && !imAuftragWien)
      || decide (16 ≤ Grundlagen.Datum.lebensalter geb stichtag) then
    .keineTagesbetreuung
  else
    match Wertung.und regelmaessig teilDesTages with
    | .ja => .tagesbetreuung
    | .nein => .keineTagesbetreuung
    | .offen => .offen

/-- § 1 Abs 1 am Stichtag `stichtag`: vor dem 3. 3. 2018 `offen`, sonst der Kern. -/
def einordnung (geb stichtag : Grundlagen.Datum) (entgeltlich ausgenommenePerson wkgg uebungseinrichtung pflichtschule imAuftragWien : Bool)
    (regelmaessig teilDesTages : W) : Einordnung :=
  if Grundlagen.Datum.lt stichtag ⟨2018, 3, 3⟩ then .offen
  else einordnungKern geb stichtag entgeltlich ausgenommenePerson wkgg uebungseinrichtung pflichtschule imAuftragWien regelmaessig teilDesTages

/-- Der Kern des § 3 Abs 1 bis 3 (Fassung ab 10. 12. 2022): Die Bewilligung ist zu erteilen, wenn die Anforderungen erfüllt
    sind und keine Gründe vorliegen, die das Wohl der Tageskinder gefährden (Abs 1). Ein Insolvenzverfahren oder die
    Nichteröffnung mangels kostendeckenden Vermögens, das in der Insolvenzdatei aufscheint, schließt die Bewilligung einer Kindergruppe aus (Abs 3, „nicht zu erteilen“):
    eine feststehende Tatsache, die vor den Wertungen wirkt; sie betrifft nur den Rechtsträger einer Kindergruppe. Sind die
    Voraussetzungen nicht erfüllt, ist das `nein`; sind beide erfüllt, `ja` (Lesart: „ist zu erteilen, wenn“ meint beides).
    Abs 1 Z 2 und Abs 2 nennen nur Rechtsträger von Kindergruppen und ihre Organe: Für Tagesmütter und Tagesväter ist `gefaehrdet`
    auf `.nein` zu setzen; ihre Eignung gehört zu den Anforderungen (Z 1). `insolvenz` heißt, dass das Verfahren in der
    Insolvenzdatei aufscheint. Die Auflagen nach Abs 4 sind nicht gerechnet.

    @key 20000265/p3/abs1
    @key 20000265/p3/abs2
    @key 20000265/p3/abs3 -/
def bewilligung (insolvenz : Bool) (gefaehrdet anforderungen : W) : W :=
  if insolvenz then .nein else Wertung.und anforderungen (Wertung.nicht gefaehrdet)

/-- § 3 am Stichtag: vor dem 10. 12. 2022 `offen`, sonst der Kern. -/
def bewilligungAm (stichtag : Grundlagen.Datum) (insolvenz : Bool) (gefaehrdet anforderungen : W) : W :=
  vorFassung ⟨2022, 12, 10⟩ stichtag (bewilligung insolvenz gefaehrdet anforderungen)

/-- § 4 Abs 1 Satz 1 (Fassung ab 3. 3. 2018): Anzeige, wenn die Beendigung der Tagesbetreuung die Dauer von zwei Monaten
    überschreitet oder dauernd ist. Lesart: `beginn` ist der erste und `ende` der letzte Tag der Beendigung; beide Tage zählen
    mit. Vom 1. 3. bis 30. 4. sind es zwei Monate; am 1. 5. ist die Dauer überschritten. Fehlt der Tag des Beginns im Zielmonat
    (31. 12. bis 28. 2.), sind die zwei Monate erst mit dem Monatsletzten um. `false` heißt nur, dass die Beendigung aus diesem
    Grund nicht anzuzeigen ist; die Anzeige sonstiger Veränderungen und von Insolvenzverfahren ist nicht gerechnet.

    @key 20000265/p4/abs1 -/
def anzeigepflicht (dauernd : Bool) (beginn ende : Grundlagen.Datum) : Bool :=
  let z := Grundlagen.Datum.plusMonate beginn 2
  dauernd || (if z.tag < beginn.tag then Grundlagen.Datum.lt z ende else Grundlagen.Datum.le z ende)

/-- § 4 Abs 1 am Stichtag: vor dem 3. 3. 2018 `offen`, sonst ja oder nein. -/
def anzeigepflichtAm (stichtag : Grundlagen.Datum) (dauernd : Bool) (beginn ende : Grundlagen.Datum) : W :=
  if Grundlagen.Datum.lt stichtag ⟨2018, 3, 3⟩ then .offen else Wertung.ofBool (anzeigepflicht dauernd beginn ende)

/-- Ergebnis der Sprachstandsfrist nach § 1a Abs 3. -/
inductive SprachstandFrist where
  /-- Die Feststellung ist bis zu diesem Tag zu machen. -/
  | bis (tag : Grundlagen.Datum)
  /-- Der Eintritt liegt nach der Frist; der Wortlaut nennt dafür keine andere. -/
  | offen
  /-- Die Regel für vierjährige Eintritte gilt nicht (das Alter ist ein anderes). -/
  | nichtDieseRegel
  deriving DecidableEq, Repr

/-- § 1a Abs 3 zweiter Satz (Fassung ab 10. 12. 2022): Kinder, die im Alter von vier Jahren erstmals eine Kindergruppe besuchen,
    sind bis spätestens 31. Oktober des Kindergartenjahres (1. September bis 31. August des Folgejahres) einer
    Sprachstandsfeststellung zu unterziehen. Lesart: das Kindergartenjahr, in dem der Eintritt liegt. Liegt der Eintritt nach
    dem 31. Oktober dieses Kindergartenjahres, nennt der Wortlaut keine Frist (`offen`). Für drei Jahre (Mai und Juni) ist diese
    Funktion nicht gerechnet. Vor dem 10. 12. 2022 `offen`. Der 31. Oktober ist der rechnerische Tag; ob er sich von einem Samstag
    oder Sonntag verschiebt, sagt der Text nicht.

    @key 20000265/p1a/abs3/satz4 -/
def sprachstandFrist (geb eintritt : Grundlagen.Datum) : SprachstandFrist :=
  if Grundlagen.Datum.lt eintritt ⟨2022, 12, 10⟩ then .offen
  else if Grundlagen.Datum.lebensalter geb eintritt ≠ 4 then .nichtDieseRegel
  else
    let kindergartenjahr := if eintritt.monat ≥ 9 then eintritt.jahr else eintritt.jahr - 1
    let frist : Grundlagen.Datum := ⟨kindergartenjahr, 10, 31⟩
    if Grundlagen.Datum.le eintritt frist then .bis frist else .offen

/-- Jahr des 7. Geburtstags nach der Lesart mit Ablauf des Vortags (VwGH 95/08/0240). -/
def jahrSiebtesLebensjahrVortag (geb : Grundlagen.Datum) : Nat :=
  (Vollendung.tag .ablaufVortag geb 7).jahr

/-- § 7a Abs 9 zweiter Satz (Fassung ab 22. 10. 2024), eine Pflicht des Magistrats als Verarbeiter: Die Daten der Kinder mit
    Behinderungen oder chronischen Erkrankungen (§ 6a) sind bis zum 31. Dezember jenes Jahres aufzubewahren, in dem das Kind das
    siebte Lebensjahr vollendet hat. Ob das
    Jahr der Vollendung das des Geburtstags oder das des Vortags ist, entscheiden die zwei Lesarten aus `Grundlagen/Vollendung`
    (VwGH 95/08/0240 und 84/03/0354). Fallen sie für das Geburtsdatum auseinander (Geburt am 1. Jänner), ist das Ergebnis `none`.

    @key 20000265/p7a/abs9 -/
def inklusionsdatenAufbewahrungBis (geb : Grundlagen.Datum) : Option Grundlagen.Datum :=
  if jahrSiebtesLebensjahrVortag geb = (Grundlagen.Datum.geburtstag geb 7).jahr then
    some ⟨jahrSiebtesLebensjahrVortag geb, 12, 31⟩
  else none

/-- § 8 Abs 1 (Höchstbetrag „bis zu“) mit § 12 Abs 2: Seit dem 1. Jänner 2002 beträgt die Höchststrafe 2 100 Euro, in Cent
    `210000`. Der Betrag steht im heute geltenden Wortlaut; dass er zwischenzeitlich unverändert galt, ist nicht verglichen
    (Lesart: die Fassung nach § 12 Abs 2). Maßgeblich ist der Tag der Tat (Lesart). Vor dem 1. 1. 2002 nennt der Text die Schilling-Angabe 30 000 S; sie ist
    hier nicht umgerechnet, daher `none` (nicht ‚keine Strafe‘).

    @key 20000265/p8/abs1/satz1
    @key 20000265/p12/abs2 -/
def hoechststrafeCent (tat : Grundlagen.Datum) : Option Nat :=
  if Grundlagen.Datum.le ⟨2002, 1, 1⟩ tat then some 210000 else none

/-!
@nicht-modelliert 20000265/p1/abs2: die zwei Formen der Tagesbetreuung; das Ergebnis hängt hier nicht daran.
@nicht-modelliert 20000265/p1/abs3: wer Rechtsträger sein kann; keine Rechnung.
@nicht-modelliert 20000265/p1a/abs1: Grundlagendokumente der Bildungsarbeit (Katalog in den Anlagen).
@nicht-modelliert 20000265/p1a/abs2: Bildungsziele, keine Rechtsfolge.
@nicht-modelliert 20000265/p1a/abs3/satz1-3: Wer feststellt und womit; der Zeitraum Mai und Juni für Dreijährige ist nicht gerechnet.
@nicht-modelliert 20000265/p1a/abs3/satz5-13: Datenverarbeitung, Förderung, Wiederholung bis 31. Oktober (auch für Fünfjährige beim ersten Besuch), letzte Feststellung und Personal sind nicht gerechnet.
@nicht-modelliert 20000265/p3/abs4: Auflagen sind Ermessen zur Vermeidung einer Gefährdung.
@nicht-modelliert 20000265/p3/abs5: nachträgliche Auflagen nach dem Stand der Technik, Verhältnismäßigkeit.
@nicht-modelliert 20000265/p3/abs6: Schließung ohne Bewilligung, keine Rechnung.
@nicht-modelliert 20000265/p4/abs2: Meldung bei Verdacht einer Gefährdung ‚unverzüglich‘, keine Rechnung.
@nicht-modelliert 20000265/p7a/abs1: Datenverarbeitung und Übermittlung, keine Frist.
@nicht-modelliert 20000265/p7a/abs2: Datenverarbeitung und Übermittlung, keine Frist.
@nicht-modelliert 20000265/p7a/abs3: Datenverarbeitung und Übermittlung, keine Frist.
@nicht-modelliert 20000265/p7a/abs4: Datenverarbeitung und Übermittlung, keine Frist.
@nicht-modelliert 20000265/p7a/abs5: Datenverarbeitung und Übermittlung, keine Frist.
@nicht-modelliert 20000265/p7a/abs6: Datenverarbeitung und Übermittlung, keine Frist.
@nicht-modelliert 20000265/p7a/abs7: Datenverarbeitung und Übermittlung, keine Frist.
@nicht-modelliert 20000265/p7a/abs8: Datenverarbeitung und Übermittlung, keine Frist.
@nicht-modelliert 20000265/p8/abs1/z1-10: die einzelnen Tatbestände; gerechnet ist nur der Höchstbetrag.
@nicht-modelliert 20000265/p8/abs2: Der Versuch ist strafbar; ohne Rechnung.
@nicht-modelliert 20000265/p12/abs1: Inkrafttreten am 1. Oktober 2001, durch die Fassungsgrenzen ersetzt.
@nicht-modelliert 20000265/p12/abs3: Erlassung von Verordnungen vor dem Inkrafttreten.
-/

-- Beispiele und Sätze

/-- Beispiel: Eine Tagesmutter betreut gegen Entgelt, regelmäßig und für einen Teil des Tages ein dreijähriges Kind. -/
example : einordnung ⟨2023, 5, 1⟩ ⟨2026, 12, 1⟩ true false false false false false .ja .ja = .tagesbetreuung := by decide

/-- Gegenbeispiel: Ohne Entgelt schließt die Tatsache die Einordnung aus, auch wenn die Wertungen offen wären. -/
example : einordnung ⟨2023, 5, 1⟩ ⟨2026, 12, 1⟩ false false false false false false .offen .offen = .keineTagesbetreuung := by decide

/-- Grenzfall: Am Tag des 16. Geburtstags ist das 16. Lebensjahr vollendet; dann ist die Betreuung keine Tagesbetreuung. -/
example : einordnung ⟨2010, 6, 15⟩ ⟨2026, 6, 15⟩ true false false false false false .ja .ja = .keineTagesbetreuung := by decide

/-- Am Tag vor dem 16. Geburtstag ist das Kind noch minderjährig im Sinn des § 1 Abs 1. -/
example : einordnung ⟨2010, 6, 15⟩ ⟨2026, 6, 14⟩ true false false false false false .ja .ja = .tagesbetreuung := by decide

/-- Der Auftrag der Stadt Wien hebt nur die Ausnahme der Pflichtschulen auf, nicht die der Übungseinrichtungen. -/
example : einordnung ⟨2018, 5, 1⟩ ⟨2026, 12, 1⟩ true false false false true true .ja .ja = .tagesbetreuung ∧
    einordnung ⟨2018, 5, 1⟩ ⟨2026, 12, 1⟩ true false false false true false .ja .ja = .keineTagesbetreuung ∧
    einordnung ⟨2018, 5, 1⟩ ⟨2026, 12, 1⟩ true false false true false true .ja .ja = .keineTagesbetreuung := by decide

/-- Eine offene Wertung bleibt offen, wenn keine Tatsache ausschließt. -/
example : einordnung ⟨2023, 5, 1⟩ ⟨2026, 12, 1⟩ true false false false false false .offen .ja = .offen := by decide

/-- Ausgewiesen (entfaltet die Definition). Feststehend schlägt offen: Ist die betreuende Person verwandt, ist das Ergebnis ‚keine Tagesbetreuung‘, nicht offen. -/
theorem wrTBG_verwandt_schlaegt_offen (geb stichtag : Grundlagen.Datum) (w₁ w₂ : W) :
    einordnungKern geb stichtag true true false false false false w₁ w₂ = .keineTagesbetreuung := by
  simp [einordnungKern]

/-- Ausgewiesen (entfaltet die Definition). Bewilligung: Ein Insolvenzverfahren beim Rechtsträger einer Kindergruppe schließt sie aus (Abs 3), auch wenn alle Wertungen ja
    wären. Für Tagesmütter ist die Eingabe `insolvenz` auf `false` zu setzen. -/
theorem wrTBG_insolvenz_nein (g a : W) : bewilligung true g a = .nein := by
  simp [bewilligung]

/-- Beispiel: Ohne Insolvenz und ohne Gefährdung ist die Bewilligung zu erteilen. -/
example : bewilligung false .nein .ja = .ja := by decide

/-- Beispiel: Eine offene Gefährdung lässt die Bewilligung offen. -/
example : bewilligung false .offen .ja = .offen := by decide

/-- Anzeige: Eine Beendigung vom 1. März bis 30. April 2026 dauert zwei Monate und überschreitet sie nicht. -/
example : anzeigepflicht false ⟨2026, 3, 1⟩ ⟨2026, 4, 30⟩ = false := by decide

/-- Anzeige: Eine Beendigung, die am 1. Mai 2026 endet, überschreitet die Dauer von zwei Monaten. -/
example : anzeigepflicht false ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ = true := by decide

/-- Anzeige: Vom 31. 12. 2025 bis 28. 2. 2026 sind es genau zwei Monate. -/
example : anzeigepflicht false ⟨2025, 12, 31⟩ ⟨2026, 2, 28⟩ = false ∧ anzeigepflicht false ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ = true := by
  decide

/-- Anzeige: Eine dauernde Beendigung ist anzeigepflichtig, auch wenn sie am ersten Tag endet. -/
example : anzeigepflicht true ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true := by decide

/-- Sprachstand: Ein Kind, das am 1. September 2026 mit vier Jahren eintritt, muss bis 31. Oktober 2026 getestet werden. -/
example : sprachstandFrist ⟨2022, 8, 20⟩ ⟨2026, 9, 1⟩ = .bis ⟨2026, 10, 31⟩ := by decide

/-- Sprachstand: Ein Kind, das am 15. Jänner 2027 mit vier Jahren eintritt, hat keine Frist, die nach dem Eintritt liegt. -/
example : sprachstandFrist ⟨2022, 8, 20⟩ ⟨2027, 1, 15⟩ = .offen := by decide

/-- Sprachstand: Ein Kind, das mit drei Jahren eintritt, fällt nicht unter diese Frist. -/
example : sprachstandFrist ⟨2023, 8, 20⟩ ⟨2026, 9, 1⟩ = .nichtDieseRegel := by decide

/-- Aufbewahrung: Wer am 15. 5. 2020 geboren ist, vollendet das siebte Lebensjahr 2027; die Daten bleiben bis 31. 12. 2027. -/
example : inklusionsdatenAufbewahrungBis ⟨2020, 5, 15⟩ = some ⟨2027, 12, 31⟩ := by decide

/-- Aufbewahrung: Am 1. 1. 2020 geborene Kinder: die Lesarten geben 2026 und 2027, das Ergebnis ist `none`. -/
example : inklusionsdatenAufbewahrungBis ⟨2020, 1, 1⟩ = none := by decide

/-- Aufbewahrung: Wer am 31. 12. 2019 geboren ist, vollendet das siebte Lebensjahr am 31. 12. 2026; die Daten bleiben bis 31. 12. 2026. -/
example : inklusionsdatenAufbewahrungBis ⟨2019, 12, 31⟩ = some ⟨2026, 12, 31⟩ := by decide

/-- § 1 Abs 1: Jede feststehende Ausschlusstatsache genügt, gleich wie die Wertungen ausfallen. -/
theorem wrTBG_ausschluss_schlaegt_offen (geb stichtag : Grundlagen.Datum) (e a k u s i : Bool) (w₁ w₂ : W)
    (h : e = false ∨ a = true ∨ k = true ∨ u = true ∨ (s = true ∧ i = false) ∨ 16 ≤ Grundlagen.Datum.lebensalter geb stichtag) :
    einordnungKern geb stichtag e a k u s i w₁ w₂ = .keineTagesbetreuung := by
  have hb : (!e || a || k || u || (s && !i) || decide (16 ≤ Grundlagen.Datum.lebensalter geb stichtag)) = true := by
    rcases h with h | h | h | h | h | h <;> simp [h]
  unfold einordnungKern
  simp only [hb, ite_true]

/-- Höchststrafe: Für Taten ab 1. 1. 2002 beträgt sie 2 100 Euro. -/
example : hoechststrafeCent ⟨2002, 1, 1⟩ = some 210000 := by decide

/-- Höchststrafe: Für eine Tat vor dem 1. 1. 2002 ist kein Euro-Betrag angegeben: `none`. -/
example : hoechststrafeCent ⟨2001, 12, 31⟩ = none := by decide

end AustrianLawLean.WrTBG.Gesetz
