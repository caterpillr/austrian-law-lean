import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.KartG.Laienrichter
import AustrianLawLean.KartG.SchadenBeweismittel

/-!
# Bundeskartellanwalt und Zusammenarbeit in der EU (§§ 75 bis 85 KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 75 (`NOR40192513`), § 76 (`NOR40065861`), § 77 (`NOR40065862`), § 78 (`NOR40065863`), § 79 (`NOR40192514`), § 80 (`NOR40065865`), § 81 (`NOR40146421`), § 82 (`NOR40065867`), § 83 (`NOR40236051`), § 83a (`NOR40236060`), § 84 (`NOR40065869`), § 85 (`NOR40065870`).

* **Der Bundeskartellanwalt** vertritt vor dem Kartellgericht die öffentlichen Interessen. Er untersteht dem Justizminister, die Bundeswettbewerbsbehörde ist die zweite Amtspartei.
* **Fünf Jahre im Amt,** eine Wiederbestellung ist möglich. Wer in den letzten vier Jahren in einer Regierung war, darf nicht bestellt werden.
* **Schweigen heißt Verzicht:** Fragt die Bundeswettbewerbsbehörde, ob er die Prüfung eines Zusammenschlusses beantragen will, hat er 14 Tage für die Antwort.
* **Kronzeugen sind geschützt:** Ihre Erklärung darf nur unter engen Bedingungen an Wettbewerbsbehörden anderer Staaten gehen.

Zum Vergleich mit früher dienen § 75 (`NOR40065860`) und § 79 (`NOR40065864`).

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 75 bis 85 (Justiz, VwGH, VfGH). Zu §§ 75 bis 82 und 83a bis 85 ist keine Entscheidung zur geltenden Rechtslage bekannt.

* **VwGH Ro 2018/04/0001** (18. März 2022): Zuständig im Sinn der Verordnung 1/2003 sind das Kartellgericht »für die Erlassung von Entscheidungen« und »die Bundeswettbewerbsbehörde und der Bundeskartellanwalt für die Antragstellung beim Kartellgericht«.
* **OGH 16 Ok 2/22p** (Rz 57): Bekommt ein Kronzeuge keine Geldbuße, darf das Kartellgericht trotzdem feststellen, dass er gegen EU-Kartellrecht verstoßen hat. Der OGH stützt sich auf EuGH C-681/11 (Schenker), Rn 50: Die Behörde darf sich »in Ausnahmefällen« auf die Feststellung beschränken, wenn das Unternehmen »an einem nationalen Kronzeugenprogramm teilgenommen hat«.

**Materialien** (Auslegungshilfe): ErläutRV 926 BlgNR XXII. GP zu §§ 58 bis 85; ErläutRV 1522 BlgNR XXV. GP zu §§ 75 und 79; ErläutRV 951 BlgNR XXVII. GP zu § 83a.

## Befunde

* **Man muss nicht Jus studiert haben** (`kartg_kartellanwalt_bestellung`): Ein Studium der Wirtschaftswissenschaften genügt auch.
* **Eine frühere Mitgliedschaft im Nationalrat sperrt nicht vier Jahre lang** (`kartg_kartellanwalt_politik`). Die Sperrfrist gilt nur für Regierungsmitglieder und Staatssekretäre.
* **Eine Verzichtserklärung vor der Anmeldung hält nur, wenn alles stimmt** (`kartg_verzicht_vorab`).
* **Ohne Zustimmung geht die Erklärung eines Kronzeugen nur weiter,** wenn er sie bei der anderen Behörde nicht mehr zurückziehen kann (`kartg_kronzeugenerklaerung_austausch`).

## Auslegung

* **§ 77 Abs 2 Satz 1:** Wer einen Anspruch auf Bezüge nach den Bezügegesetzen hat, ist ausgeschlossen. Ob das auch bei bloßen Ansprüchen aus einer früheren Tätigkeit so ist, ist eine Eingabe.
* **§ 77 Abs 2 Satz 2:** Die vier Jahre sind vom Tag der Bestellung zurückgerechnet. War der letzte Tag in der Regierung genau vier Jahre davor, ist das Ergebnis `offen`: Das Gesetz sagt nicht, ob dieser Tag noch in die vier Jahre fällt.
* **§ 78 Abs 1 Z 1 und 4:** Es gilt, was zuerst eintritt. Zum Geburtstag am 1. Jänner siehe `KartG.Laienrichter`.
* **§ 78 Abs 2 Z 4:** Die sechs Monate zählen ab dem ersten Tag, an dem die Person ausfällt.
* **§ 82 Abs 1:** Die 14 Tage sind keine Frist für einen Schriftsatz im Prozess. Endet sie an einem freien Tag, gilt der nächste Werktag (§ 903 ABGB, `Grundlagen.MaterielleFrist`).
* **§ 83a** nennt nur Behörden der EU- und EWR-Staaten, nicht die Kommission. Zu ihr ist das Ergebnis ‚nicht geregelt‘.
* **§ 84** nennt nur den Bundeskartellanwalt. Nach den Erläuterungen kommen solche Erklärungen für das Kartellgericht nicht in Betracht.

## Zeitlicher Bereich

* Das Gesetz gilt seit 1. Jänner 2006. Funktionen, die nach einem Tag fragen, geben davor `none`, die übrigen gelten ab diesem Tag.
* § 75 Abs 3 lässt seit 1. Mai 2017 mehrere Stellvertreter zu (§ 86 Abs 5). § 79 Abs 2 gilt in dieser Fassung seit 12. Februar 2015 (§ 86 Abs 8). § 83a gilt seit 10. September 2021 (§ 86 Abs 11).

## Nicht modelliert

* @nicht-modelliert p75/abs1/satz1, p75/abs1/satz2, p75/abs2: Aufgabe, Unabhängigkeit vom Gericht und Unterstellung; keine Bedingung.
* @nicht-modelliert p76/abs1/satz2: Eine Wiederbestellung ist ohne weitere Bedingung zulässig. Sie beginnt eine neue Funktion, die `funktionsende` ab ihrem Tag rechnet.
* @nicht-modelliert p76/abs3/satz2: Wo die Ausschreibung kundzumachen ist.
* @nicht-modelliert p78/abs1/z2: Endet das Dienstverhältnis, endet auch die Funktion; wann es endet, regelt das Dienstrecht.
* @nicht-modelliert p79/abs1/satz1, p79/abs1/satz2, p79/abs1/satz3, p79/abs3, p79/abs4/satz1, p79/abs4/satz2: Dienstrecht von Bundesbediensteten und Vertragsbediensteten.
* @nicht-modelliert p79/abs5/satz1: Die Funktion ist hauptberuflich. Welche Tätigkeit daneben verboten ist, sagt erst Satz 2.
* @nicht-modelliert p80/abs1, p80/abs2, p80/abs3: Kanzlei, Zustellung und Ausgaben über das Oberlandesgericht Wien; keine Bedingung.
* @nicht-modelliert p81/abs1: Eingaben, die ein Verfahren oder eine Untersuchung anregen, kann der Bundeskartellanwalt an die Bundeswettbewerbsbehörde weiterleiten. Er muss es nicht, und eine Folge hat es nicht.
* @nicht-modelliert p81/abs3/satz1, p81/abs3/z1, p81/abs3/z2, p81/abs3/z3: Was der Bundeskartellanwalt bei der Bundeswettbewerbsbehörde verlangen kann, soweit er es für seine Aufgaben braucht.
* @nicht-modelliert p83/abs2: Das Verfahren richtet sich nach dem KartG, gerechnet in den anderen Modulen.
* @nicht-modelliert p85/t1: Gerichte schicken Urteile nach EU-Kartellrecht über die Bundeswettbewerbsbehörde an die Kommission; ein Ablauf.
* Die Beträge der Gehaltsgruppe R2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 75 bis 85 KartG, VwGH Ro 2018/04/0001, OGH 16 Ok 2/22p (Bundeskartellanwalt: Stellvertreter, Bestellung, Funktionsdauer, Enthebung, Gehalt, Nebentätigkeit, Verzicht auf Prüfungsantrag; Zuständigkeit für EU-Kartellrecht, Austausch von Kronzeugenerklärungen) | `kartg_kartellanwalt_stellvertreter`, `kartg_kartellanwalt_vorschlag`, `kartg_kartellanwalt_ausschreibung`, `kartg_kartellanwalt_bestellung`, `kartg_kartellanwalt_politik`, `kartg_kartellanwalt_funktionsende`, `kartg_kartellanwalt_enthebung`, `kartg_kartellanwalt_krankheit`, `kartg_kartellanwalt_gehalt`, `kartg_kartellanwalt_nebentaetigkeit`, `kartg_pruefungsantrag_stellungnahme`, `kartg_verzicht_schweigen`, `kartg_verzicht_schweigen_feiertag`, `kartg_verzicht_vorab`, `kartg_eu_zustaendig`, `kartg_kronzeugenerklaerung_austausch`, `kartg_eu_erklaerungen`

namespace AustrianLawLean.KartG.Bundeskartellanwalt

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.KartG.Laienrichter (jahrDesAmtsendes)
open AustrianLawLean.KartG.SchadenBeweismittel (Stelle)
open AustrianLawLean.KartG.Uebergangsrecht (abInkrafttreten mai2017 novelle2021)

/-! ## Bestellung (§§ 75 bis 77) -/

/-- § 75 Abs 3: Sind so viele Stellvertreter zulässig? Einer war immer nötig, seit 1. Mai 2017 dürfen es mehr sein. `none`: vor 2006.
    * @key p75/abs3 -/
def stellvertreterZulaessig (tag : KalenderTag) (anzahl : Nat) : Option Bool :=
  abInkrafttreten tag (if tag.val.lt mai2017.val then anzahl == 1 else 1 ≤ anzahl)

/-- Mehr als ein Stellvertreter ist erst seit 1. Mai 2017 möglich, ganz ohne geht es nie. -/
theorem kartg_kartellanwalt_stellvertreter :
    [0, 1, 2].map (stellvertreterZulaessig (kt 2017 4 30)) = [some false, some true, some false] ∧ [0, 1, 2].map (stellvertreterZulaessig (kt 2017 5 1)) = [some false, some true, some true] ∧ stellvertreterZulaessig (kt 2005 12 31) 1 = none := by
  decide

/-- Das Amt, um das es geht. -/
inductive Amt where
  | bundeskartellanwalt
  | stellvertreter
  deriving DecidableEq, Repr

/-- Wer dem Bundespräsidenten die Bestellung oder die Enthebung vorschlägt. -/
inductive Vorschlag where
  | bundesregierung
  | justizminister
  deriving DecidableEq, Repr

/-- § 76 Abs 2, § 78 Abs 2: Wer schlägt die Bestellung vor und beantragt eine Enthebung?
    * @key p76/abs2 -/
def Amt.vorschlagVon : Amt → Vorschlag
  | .bundeskartellanwalt => .bundesregierung
  | .stellvertreter => .justizminister

/-- Beim Bundeskartellanwalt ist die ganze Bundesregierung am Zug, beim Stellvertreter der Justizminister. -/
theorem kartg_kartellanwalt_vorschlag : Amt.bundeskartellanwalt.vorschlagVon = .bundesregierung ∧ Amt.stellvertreter.vorschlagVon = .justizminister := by
  decide

/-- § 76 Abs 3 Satz 1: Wer darf die Bestellung jetzt vorschlagen? `ausgeschrieben`: Der Justizminister hat die Stelle vorher allgemein ausgeschrieben. `none`: noch niemand.
    * @key p76/abs3/satz1 -/
def Amt.bestellungVorschlagen (a : Amt) (ausgeschrieben : Bool) : Option Vorschlag := if ausgeschrieben then some a.vorschlagVon else none

/-- Ohne Ausschreibung darf weder die Bundesregierung noch der Justizminister jemanden vorschlagen. -/
theorem kartg_kartellanwalt_ausschreibung :
    [Amt.bundeskartellanwalt, .stellvertreter].map (·.bestellungVorschlagen true) = [some .bundesregierung, some .justizminister] ∧ [Amt.bundeskartellanwalt, .stellvertreter].map (·.bestellungVorschlagen false) = [none, none] := by
  decide

/-- Das abgeschlossene Studium. -/
inductive Studium where
  | rechtswissenschaft
  | wirtschaftswissenschaft
  | anderesOderKeines
  deriving DecidableEq, Repr

/-- Eine Bewerberin oder ein Bewerber. -/
structure Bewerbung where
  /-- Persönlich und fachlich geeignet (§ 77 Abs 1 Z 1). -/
  geeignet : Wertung
  studium : Studium
  /-- Volle Jahre Berufserfahrung im Wettbewerbsrecht, in Verwaltung, Rechtsprechung oder Wissenschaft (§ 77 Abs 1 Z 3). -/
  erfahrungJahre : Nat
  /-- Anspruch auf Bezüge nach den Bezügegesetzen von Bund und Ländern (§ 77 Abs 2 Satz 1), zum Beispiel als Abgeordnete zum Nationalrat. -/
  politikerbezug : Wertung
  /-- Letzter Tag als Mitglied einer Bundes- oder Landesregierung oder als Staatssekretär; `none`: nie. -/
  regierungBis : Option KalenderTag

/-- § 77: Darf die Person am Tag `tag` bestellt werden? `offen` auch, wenn sie genau vier Jahre davor zuletzt in der Regierung war. `none`: vor 2006.
    * @key p77/abs1/satz1, p77/abs1/z1, p77/abs1/z2, p77/abs1/z3, p77/abs2/satz1, p77/abs2/satz2 -/
def Bewerbung.bestellbar (b : Bewerbung) (tag : KalenderTag) : Option Wertung :=
  let gesperrt : Wertung := match b.regierungBis with
    | some r => if tag.val.lt (r.val.plusJahre 4) then .ja else if tag.val = r.val.plusJahre 4 then .offen else .nein
    | none => .nein
  abInkrafttreten tag (und (ofBool (b.studium != .anderesOderKeines && decide (5 ≤ b.erfahrungJahre))) (und (nicht gesperrt) (und b.geeignet (nicht b.politikerbezug))))

/-- Eine Ökonomin mit fünf Jahren Erfahrung im Wettbewerbsrecht. -/
def oekonomin : Bewerbung := ⟨.ja, .wirtschaftswissenschaft, 5, .nein, none⟩

/-- Ein Studium der Wirtschaftswissenschaften genügt, vier Jahre Erfahrung genügen nicht. -/
theorem kartg_kartellanwalt_bestellung :
    oekonomin.bestellbar (kt 2026 3 2) = some .ja ∧ { oekonomin with studium := .rechtswissenschaft }.bestellbar (kt 2026 3 2) = some .ja ∧ { oekonomin with studium := .anderesOderKeines }.bestellbar (kt 2026 3 2) = some .nein ∧ { oekonomin with erfahrungJahre := 4 }.bestellbar (kt 2026 3 2) = some .nein ∧ { oekonomin with geeignet := .offen }.bestellbar (kt 2026 3 2) = some .offen ∧ oekonomin.bestellbar (kt 2005 12 31) = none := by
  decide

/-- Wer bis 1. März 2022 in einer Regierung war, darf bis 28. Februar 2026 nicht bestellt werden und ab 2. März 2026 schon. Für den 1. März 2026 ist es nicht geklärt. Eine Abgeordnete darf es nicht, solange sie Bezüge hat; danach sofort. -/
theorem kartg_kartellanwalt_politik :
    [kt 2026 2 28, kt 2026 3 1, kt 2026 3 2].map { oekonomin with regierungBis := some (kt 2022 3 1) }.bestellbar = [some .nein, some .offen, some .ja] ∧ { oekonomin with politikerbezug := .ja }.bestellbar (kt 2026 3 2) = some .nein ∧ { oekonomin with politikerbezug := .offen }.bestellbar (kt 2026 3 2) = some .offen := by
  decide

/-! ## Ende der Funktion (§ 78) -/

/-- § 76 Abs 1, § 78 Abs 1 Z 1 und 4: Letzter Tag der Funktion ohne Wiederbestellung, frühestens und spätestens: fünf Jahre nach der Bestellung oder das Ende des Jahres, in dem die Person 65 wird. Die zwei Tage unterscheiden sich nur bei einem Geburtstag am 1. Jänner. `none`: Die Bestellung liegt vor 2006, die Angaben passen nicht, oder das Jahr, in dem die Person 65 wird, war bei der Bestellung (bei Geburtstag am 1. Jänner vielleicht) schon vorbei.
    * @key p76/abs1/satz1, p78/abs1/satz1, p78/abs1/z1, p78/abs1/z4 -/
def funktionsende (geburt bestellung : KalenderTag) : Option (Nat × Nat) :=
  let periode := (bestellung.val.plusJahre 5).toTag - 1
  let (frueh, spaet) := jahrDesAmtsendes geburt
  if KartG.Uebergangsrecht.inKraft.val.le bestellung.val && geburt.val.lt bestellung.val && bestellung.val.jahr ≤ frueh then some (min periode (Grundlagen.Datum.mk frueh 12 31).toTag, min periode (Grundlagen.Datum.mk spaet 12 31).toTag) else none

/-- Wer am 1. Juli 2026 bestellt wird, bleibt bis 30. Juni 2031. Wer 2028 65 wird, nur bis Ende 2028. -/
theorem kartg_kartellanwalt_funktionsende :
    funktionsende (kt 1975 5 4) (kt 2026 7 1) = some ((kt 2031 6 30).val.toTag, (kt 2031 6 30).val.toTag) ∧ funktionsende (kt 1963 5 4) (kt 2026 7 1) = some ((kt 2028 12 31).val.toTag, (kt 2028 12 31).val.toTag) ∧ funktionsende (kt 1964 1 1) (kt 2026 7 1) = some ((kt 2028 12 31).val.toTag, (kt 2029 12 31).val.toTag) ∧
    funktionsende (kt 2026 7 1) (kt 2026 7 1) = none ∧ funktionsende (kt 1960 5 4) (kt 2005 12 31) = none ∧ funktionsende (kt 1960 5 4) (kt 2006 1 1) = some ((kt 2010 12 31).val.toTag, (kt 2010 12 31).val.toTag) ∧ funktionsende (kt 1960 5 4) (kt 2026 7 1) = none ∧ funktionsende (kt 1961 5 4) (kt 2026 7 1) = some ((kt 2026 12 31).val.toTag, (kt 2026 12 31).val.toTag) := by
  decide +kernel

/-- Warum die Funktion vorzeitig enden soll (§ 78 Abs 2). -/
inductive Grund where
  /-- Die Person ersucht darum. -/
  | ersuchen (schriftlich : Bool)
  /-- Verfehlungen. `schwer`: So schwer, dass es dem Amt schaden würde, wenn sie bliebe. -/
  | verfehlung (schwer : Wertung)
  /-- Sie kann die Aufgaben gesundheitlich nicht erfüllen. `dauerhaft`: Besserung ist voraussichtlich ausgeschlossen. -/
  | gesundheit (dauerhaft : Wertung)
  /-- Sie fällt wegen Krankheit, Unfall oder Gebrechen aus. `seit`: erster Tag. -/
  | ausfall (seit heute : KalenderTag)

/-- § 78 Abs 2: Ist die Person zu entheben?
    * @key p78/abs1/z3, p78/abs2/satz1, p78/abs2/z1, p78/abs2/z2, p78/abs2/z3, p78/abs2/z4 -/
def Grund.zuEntheben : Grund → Ausgang
  | .ersuchen schriftlich => folgeWenn (ofBool schriftlich)
  | .verfehlung schwer => folgeWenn schwer
  | .gesundheit dauerhaft => folgeWenn dauerhaft
  | .ausfall seit heute => folgeWenn (ofBool ((seit.val.plusMonate 6).le heute.val))

/-- Nicht jede Verfehlung kostet das Amt, nur eine schwere. Ein Rücktritt muss schriftlich sein. -/
theorem kartg_kartellanwalt_enthebung :
    (Grund.ersuchen true).zuEntheben = .besteht ∧ (Grund.ersuchen false).zuEntheben = .nichtGeregelt ∧ (Grund.verfehlung .ja).zuEntheben = .besteht ∧ (Grund.verfehlung .nein).zuEntheben = .nichtGeregelt ∧ (Grund.gesundheit .ja).zuEntheben = .besteht ∧ (Grund.gesundheit .offen).zuEntheben = .offen := by
  decide

/-- Wer seit 2. Februar 2026 krank ist, hat am 1. August sechs Monate gefehlt. Ab 2. August sind es mehr. -/
theorem kartg_kartellanwalt_krankheit :
    (Grund.ausfall (kt 2026 2 2) (kt 2026 8 1)).zuEntheben = .nichtGeregelt ∧ (Grund.ausfall (kt 2026 2 2) (kt 2026 8 2)).zuEntheben = .besteht := by
  decide

/-! ## Gehalt und Nebentätigkeit (§ 79) -/

/-- § 79 Abs 2: Gehaltsstufe eines Richters der Gehaltsgruppe R2 und Zulage in halben Vorrückungsbeträgen. `none`: vor 2006.
    * @key p79/abs2/satz1, p79/abs2/z1, p79/abs2/z2 -/
def Amt.gehalt (a : Amt) (tag : KalenderTag) : Option (Nat × Nat) :=
  let neu := (kt 2015 2 12).val.le tag.val
  abInkrafttreten tag <| match a with
  | .bundeskartellanwalt => (if neu then 9 else 8, 0)
  | .stellvertreter => (7, if neu then 1 else 0)

/-- Seit 12. Februar 2015 bekommt der Bundeskartellanwalt das Gehalt der Stufe 9, der Stellvertreter das der Stufe 7 und dazu einen halben Vorrückungsbetrag. -/
theorem kartg_kartellanwalt_gehalt :
    Amt.bundeskartellanwalt.gehalt (kt 2015 2 12) = some (9, 0) ∧ Amt.stellvertreter.gehalt (kt 2015 2 12) = some (7, 1) ∧ Amt.bundeskartellanwalt.gehalt (kt 2015 2 11) = some (8, 0) ∧ Amt.stellvertreter.gehalt (kt 2015 2 11) = some (7, 0) ∧ Amt.stellvertreter.gehalt (kt 2005 12 31) = none := by
  decide

/-- § 79 Abs 5: Ist eine weitere Tätigkeit verboten? Es genügt eine der drei Gefahren. Für Tätigkeiten nach § 4 des Unvereinbarkeitsgesetzes, zum Beispiel in der Leitung einer Bank, gilt das „insbesondere“.
    * @key p79/abs5/satz2 -/
def nebentaetigkeitVerboten (behindert zweifelAnUnbefangenheit gefaehrdetFunktion : Wertung) : Wertung := oder behindert (oder zweifelAnUnbefangenheit gefaehrdetFunktion)

/-- Behindert eine Tätigkeit nichts und weckt sie keine Zweifel, ist sie nicht verboten. Wer Zweifel an seiner Unbefangenheit weckt, darf die Tätigkeit nicht ausüben, auch wenn sie kaum Zeit kostet. -/
theorem kartg_kartellanwalt_nebentaetigkeit :
    nebentaetigkeitVerboten .nein .nein .nein = .nein ∧ nebentaetigkeitVerboten .nein .ja .nein = .ja ∧ nebentaetigkeitVerboten .ja .nein .nein = .ja ∧ nebentaetigkeitVerboten .nein .nein .ja = .ja ∧ nebentaetigkeitVerboten .offen .nein .nein = .offen := by
  decide

/-! ## Zusammenschlüsse (§§ 81, 82) -/

/-- § 81 Abs 2: Darf der Bundeskartellanwalt die Prüfung eines Zusammenschlusses schon beantragen? Er muss der Bundeswettbewerbsbehörde vorher Gelegenheit zur Stellungnahme geben. Äußern muss sie sich nicht.
    * @key p81/abs2 -/
def pruefungsantragErlaubt (gelegenheitZurStellungnahme : Bool) : Ausgang := if gelegenheitZurStellungnahme then .besteht else .ausgeschlossen

/-- Zuerst wird die Bundeswettbewerbsbehörde gefragt, dann der Antrag gestellt. -/
theorem kartg_pruefungsantrag_stellungnahme : pruefungsantragErlaubt true = .besteht ∧ pruefungsantragErlaubt false = .ausgeschlossen := by
  decide

/-- Was der Bundeskartellanwalt auf das Ersuchen der Bundeswettbewerbsbehörde tut. -/
inductive Antwort where
  | verzichtet
  /-- Er erklärt an diesem Tag, dass er nicht verzichtet. -/
  | verzichtetNicht (tag : KalenderTag)
  /-- Bis zu diesem Tag hat er nichts erklärt. -/
  | schweigtBis (tag : KalenderTag)

/-- § 82 Abs 1: Hat der Bundeskartellanwalt auf den Prüfungsantrag verzichtet? `zustellung`: Tag, an dem ihm das Ersuchen zugestellt wurde. Ob er überhaupt noch verzichten kann, rechnet `KartG.Pruefverfahren.verzichtMoeglich`. `none`: Zustellung vor 2006.
    * @key p82/abs1/satz1, p82/abs1/satz2, p82/abs1/satz3 -/
def Antwort.istVerzicht (a : Antwort) (k : Fristkalender) (zustellung : KalenderTag) : Option Wertung :=
  abInkrafttreten zustellung <| match a with
  | .verzichtet => .ja
  | .verzichtetNicht tag | .schweigtBis tag => nicht (inFrist k (zustellung.val.plusTage 14) tag.val)

/-- Das Ersuchen kommt am Montag, 7. September 2026. Am 21. September kann der Bundeskartellanwalt noch Nein sagen. Ab 22. September gilt sein Schweigen als Verzicht, eine spätere Antwort ändert daran nichts. -/
theorem kartg_verzicht_schweigen :
    (Antwort.schweigtBis (kt 2026 9 21)).istVerzicht (argKalender .nein) (kt 2026 9 7) = some .nein ∧ (Antwort.schweigtBis (kt 2026 9 22)).istVerzicht (argKalender .nein) (kt 2026 9 7) = some .ja ∧ (Antwort.schweigtBis (kt 2026 9 22)).istVerzicht (argKalender .nein) (kt 2026 9 8) = some .nein ∧ (Antwort.verzichtetNicht (kt 2026 9 21)).istVerzicht (argKalender .nein) (kt 2026 9 7) = some .nein ∧ (Antwort.verzichtetNicht (kt 2026 9 22)).istVerzicht (argKalender .nein) (kt 2026 9 7) = some .ja ∧
    Antwort.verzichtet.istVerzicht (argKalender .nein) (kt 2026 9 7) = some .ja ∧ Antwort.verzichtet.istVerzicht (argKalender .nein) (kt 2005 12 31) = none := by
  decide +kernel

/-- Kommt das Ersuchen am 18. Dezember 2026, ist der 14. Tag der Neujahrstag, ein Freitag. Der Bundeskartellanwalt kann noch am Montag, 4. Jänner 2027, Nein sagen, am 5. Jänner nicht mehr. -/
theorem kartg_verzicht_schweigen_feiertag :
    (Antwort.verzichtetNicht (kt 2027 1 4)).istVerzicht (argKalender .nein) (kt 2026 12 18) = some .nein ∧ (Antwort.verzichtetNicht (kt 2027 1 5)).istVerzicht (argKalender .nein) (kt 2026 12 18) = some .ja := by
  decide +kernel

/-- § 82 Abs 2: Bindet ein Verzicht, der vor der Anmeldung erklärt wurde? `stimmtUeberein`: Angemeldet wird genau, was beabsichtigt war. `falscheAngaben`: Der Verzicht beruht auf unrichtigen oder unvollständigen Angaben. `zuVertreten`: Ein beteiligtes Unternehmen ist dafür verantwortlich.
    * @key p82/abs2 -/
def vorabverzichtBindet (stimmtUeberein falscheAngaben zuVertreten : Wertung) : Wertung := und stimmtUeberein (nicht (und falscheAngaben zuVertreten))

/-- Wer nach dem Verzicht einen anderen Zusammenschluss anmeldet oder falsche Angaben gemacht hat, kann sich nicht auf den Verzicht verlassen. Kann er nichts für den Fehler, gilt der Verzicht. -/
theorem kartg_verzicht_vorab :
    vorabverzichtBindet .ja .nein .nein = .ja ∧ vorabverzichtBindet .nein .nein .nein = .nein ∧ vorabverzichtBindet .ja .ja .ja = .nein ∧ vorabverzichtBindet .ja .ja .nein = .ja ∧ vorabverzichtBindet .ja .ja .offen = .offen := by
  decide

/-! ## Unionsrecht (§§ 83 bis 84) -/

/-- Was bei einem Verstoß gegen Art. 101 oder 102 AEUV zu tun ist. -/
inductive Aufgabe where
  | entscheiden
  | antragStellen
  deriving DecidableEq, Repr

/-- § 83 Abs 1, § 3 Abs 1 WettbG: Wer ist zuständige Wettbewerbsbehörde im Sinn der Verordnung (EG) Nr. 1/2003?
    * @key p83/abs1/satz1, p83/abs1/z1, p83/abs1/z2 -/
def Aufgabe.zustaendig : Aufgabe → List Stelle
  | .entscheiden => [.kartellgericht]
  | .antragStellen => [.bundeskartellanwalt, .bundeswettbewerbsbehoerde]

/-- Als Wettbewerbsbehörde entscheidet das Kartellgericht; die zwei anderen stellen Anträge. Über Schadenersatz oder ungültige Verträge wegen EU-Kartellrechts entscheiden die Zivilgerichte, das regelt § 83 nicht. -/
theorem kartg_eu_zustaendig : Aufgabe.entscheiden.zustaendig = [.kartellgericht] ∧ Aufgabe.antragStellen.zustaendig = [.bundeskartellanwalt, .bundeswettbewerbsbehoerde] := by
  decide

/-- An wen eine Kronzeugenerklärung gehen soll. -/
inductive Empfaenger where
  /-- Wettbewerbsbehörde eines EU- oder EWR-Staats. -/
  | behoerdeEuEwr
  /-- Die Europäische Kommission. -/
  | kommission
  deriving DecidableEq, Repr

/-- § 83a: Dürfen Kartellgericht oder Bundeskartellanwalt die Erklärung austauschen? `zustimmung`: Wer sie abgegeben hat, stimmt zu. `gleicherVerstoss`: Er hat dort eine Erklärung zum selben Verstoß abgegeben. `ruecknahmeMoeglich`: Er kann sie dort noch zurückziehen, wenn die Erklärung weitergeleitet wird. `none`: vor 2006.
    * @key p83a/t1 -/
def austausch (e : Empfaenger) (tag : KalenderTag) (zustimmung : Bool) (gleicherVerstoss ruecknahmeMoeglich : Wertung) : Option Ausgang :=
  abInkrafttreten tag <| if e = .kommission || tag.val.lt novelle2021.val then .nichtGeregelt else match oder (ofBool zustimmung) (und gleicherVerstoss (nicht ruecknahmeMoeglich)) with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Mit Zustimmung darf die Erklärung weitergegeben werden. Ohne sie nur, wenn die andere Behörde schon eine Erklärung zum selben Verstoß hat, die nicht mehr zurückgezogen werden kann. -/
theorem kartg_kronzeugenerklaerung_austausch :
    austausch .behoerdeEuEwr (kt 2026 3 2) true .nein .ja = some .besteht ∧ austausch .behoerdeEuEwr (kt 2026 3 2) false .ja .nein = some .besteht ∧ austausch .behoerdeEuEwr (kt 2026 3 2) false .ja .ja = some .ausgeschlossen ∧ austausch .behoerdeEuEwr (kt 2026 3 2) false .nein .nein = some .ausgeschlossen ∧ austausch .behoerdeEuEwr (kt 2026 3 2) false .ja .offen = some .offen ∧
    austausch .kommission (kt 2026 3 2) false .nein .ja = some .nichtGeregelt ∧ austausch .behoerdeEuEwr (kt 2021 9 10) false .nein .nein = some .ausgeschlossen ∧ austausch .behoerdeEuEwr (kt 2021 9 9) false .nein .nein = some .nichtGeregelt ∧ austausch .behoerdeEuEwr (kt 2005 12 31) true .ja .nein = none := by
  decide

/-- § 84: Darf diese Stelle gegenüber der Kommission und den Wettbewerbsbehörden der anderen Mitgliedstaaten Erklärungen zur Zusammenarbeit abgeben, zum Beispiel zum Schutz von Kronzeugen? Zur Bundeswettbewerbsbehörde sagt § 84 nichts.
    * @key p84/t1 -/
def erklaerungen : Stelle → Ausgang
  | .bundeskartellanwalt => .besteht
  | .kartellgericht | .bundeswettbewerbsbehoerde | .andere => .nichtGeregelt

/-- § 84 gibt dieses Recht nur dem Bundeskartellanwalt. -/
theorem kartg_eu_erklaerungen : [.bundeskartellanwalt, .kartellgericht, .bundeswettbewerbsbehoerde].map erklaerungen = [.besteht, .nichtGeregelt, .nichtGeregelt] := by
  decide

end AustrianLawLean.KartG.Bundeskartellanwalt
