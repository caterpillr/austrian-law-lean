import AustrianLawLean.ArbVG.Kuendigungsanfechtung
import AustrianLawLean.LAG.PersonelleMitwirkung
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Anfechtung von Kündigung und Entlassung (§§ 354 bis 356 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 354 (`NOR40245768`), § 355 (`NOR40232974`), § 356 (`NOR40232975`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). § 354 Abs 3 Z 1 lit i (Sicherheitsvertrauensperson und Präventivfachkräfte) gilt in der heutigen Fassung seit 1. Juli 2022 (§ 430 Abs 5, BGBl. I Nr. 115/2022); für frühere Tage `offen`.

Zitate:
* **§ 354 Abs 1:** „Die Betriebsinhaberin bzw. der Betriebsinhaber hat vor jeder Kündigung einer Arbeitnehmerin bzw. eines Arbeitnehmers den Betriebsrat zu verständigen, der innerhalb von acht Tagen dazu Stellung nehmen kann.“
* **§ 354 Abs 4 Satz 3:** „Dies gilt für Arbeitnehmerinnen und Arbeitnehmer, die im Zeitpunkt ihrer Einstellung das 50. Lebensjahr vollendet haben, erst ab Vollendung des zweiten Beschäftigungsjahres im Betrieb oder Unternehmen, dem der Betrieb angehört.“
* **§ 356 Abs 2 Satz 1:** „Wurde in Betrieben, in denen Betriebsräte nicht zu bestellen sind, eine Arbeitnehmerin oder ein Arbeitnehmer gekündigt und ist die Kündigung offensichtlich wegen Ausübung des Koalitionsrechtes oder wegen der Tätigkeit als Mitglied der gesetzlichen Interessenvertretung erfolgt, so kann sie bzw. er binnen vier Wochen die Kündigung bei Gericht anfechten.“

## Rechtsprechung

Zum Kündigungsvorverfahren nach dem Landarbeitsgesetz 1984 (§ 210) hat der OGH die zu § 105 ArbVG ergangene Rechtsprechung herangezogen und einen sachlichen und zeitlichen Zusammenhang zwischen Verständigung und Kündigung verlangt; rund zwölf Wochen Abstand genügten im entschiedenen Fall nicht
(OGH 8 ObA 26/07t, 11. Oktober 2007, ECLI:AT:OGH0002:2007:008OBA00026.07T.1011.000; Volltext gelesen). Der Zusammenhang ist hier nicht gerechnet.
Zum wortgleichen § 105 Abs 4 ArbVG: Nach einem Widerspruch geht das Anfechtungsrecht nur über, wenn der Betriebsrat zur Anfechtung aufgefordert wurde, auch wenn er dem Verlangen nicht entsprochen hätte
(OGH RS0133000, ECLI:AT:OGH0002:2020:RS0133000; wiedergegeben in `ArbVG.Kuendigungsverfahren`). Das Modell übernimmt das für § 354 Abs 6 Satz 3. Zum LAG selbst gibt es dazu keine gefundene Entscheidung.
RIS Justiz, „LAG §N“, abgerufen am 2027-01-01: keine Treffer für §§ 354 bis 356; Volltextsuche zum Vorläuferrecht mit ‚Landarbeitsordnung‘ und ‚Landarbeitsgesetz‘. VwGH und VfGH nicht abgefragt.

## Annahmen

* Die acht Tage zur Stellungnahme und die Anfechtungsfristen sind Fristen für Handlungen: Ein Wochenende oder Feiertag als letzter Tag verschiebt auf den nächsten Werktag, am Karfreitag ist das offen (Europäisches Fristenübereinkommen). Die drei Arbeitstage des § 355 Abs 1 verschieben sich nicht; sie zählen nach dem Kalender des Betriebs.
* § 356 Abs 2 nennt keinen Beginn der vier Wochen; das Modell rechnet ab Zugang der Kündigung.
* Ohne Verständigung läuft die Frist nicht, die Kündigung ist damit ‚vor Ablauf dieser Frist‘ ausgesprochen.

## Vergleich mit dem ArbVG

Gleich (Wortlaut): § 354 Abs 2, Abs 3 Z 2, Abs 5 und Abs 8 bis 10 mit § 105 Abs 2, Abs 3 Z 2, Abs 3c und Abs 5 bis 7; Abs 6 Satz 3 bis 6 mit § 105 Abs 4; § 355 mit § 106; § 356 Abs 1 mit § 107.
Abweichend: acht Tage statt einer Woche zur Stellungnahme (§ 105 Abs 1); zwei Wochen statt einer für die Anfechtung durch den Betriebsrat (§ 105 Abs 4); die gesetzliche Interessenvertretung zählt in Z 1 lit b mit; kein Grund ‚Sprecher‘ (§ 105 Abs 3 Z 1 lit j);
keine Nachtschwerarbeit (§ 105 Abs 3a); für bei der Einstellung 50-Jährige gilt der Altersschutz erst ab zwei Jahren (§ 105 Abs 3b ArbVG: bei Einstellung ab 1. Juli 2017 gar nicht, davor ebenfalls ab zwei Jahren); § 356 Abs 2 hat im ArbVG keine Entsprechung.

## Nicht modelliert

* `@nicht-modelliert 20011524/p354/abs2/satz1: Beratungsverlangen; Rechtsfolge in `LAG.Befugnisse` nicht berührt`
* `@nicht-modelliert 20011524/p354/abs7: Klage beim örtlich unzuständigen Gericht gilt als rechtzeitig; die Fristfunktionen fragen nicht nach dem Gericht`
* `@nicht-modelliert 20011524/p354/abs10: Rechtsfolge der stattgebenden Entscheidung, ohne eigenes Tatbestandsmerkmal`
* `@nicht-modelliert 20011524/p355/abs2/satz3: Verweis auf § 354 Abs 6 bis 10, gerechnet in den Funktionen zu § 354`
* `@nicht-modelliert 20011524/p356/abs1/satz2: Verweis auf § 354 Abs 7`
* `@nicht-modelliert 20011524/p356/abs2/satz2: Rechtsfolge der stattgebenden Entscheidung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 354 bis 356 LAG (Vorverfahren, Anfechtungsgründe, Fristen), OGH 8 ObA 26/07t | `lag_vorverfahren_grenzen`, `lag_anfechtungsfristen`

namespace AustrianLawLean.LAG.Kuendigungsanfechtung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.ArbVG.Kuendigungsanfechtung (BrStellung Anfechtender)

/-- § 354 Abs 1 und 2: Ist die Kündigung wegen des Vorverfahrens rechtsunwirksam? `verstaendigt`: Tag der Verständigung des Betriebsrats; `stellungnahme`: eine Stellungnahme lag bei der Kündigung vor.
    Ohne Betriebsrat gibt es das Vorverfahren nicht (§ 356).
    @key 20011524/p354/abs1
    @key 20011524/p354/abs2/satz2 -/
def lag_vorverfahrenUnwirksam (betriebsratBesteht : Bool) (verstaendigt : Option Datum) (stellungnahme : Bool) (kuendigung : Datum) : Wertung :=
  if !betriebsratBesteht then .nein
  else match verstaendigt with
    | none => .ja
    | some v =>
      if Datum.lt kuendigung v then .ja
      else if stellungnahme then .nein
      else Elternkarenz.bisZum (v.plusTage 8) kuendigung

/-- Die Gründe des § 354 Abs 3 Z 1. -/
inductive Motiv where
  | gewerkschaftsbeitritt
  | gewerkschaftOderInteressenvertretung
  | betriebsversammlung
  | wahlorgan
  | bewerbungOderFruehereTaetigkeit
  | schlichtungsstelle
  | praesenzZivildienst
  | ansprueche
  | sicherheitsvertrauenOderPraevention
  deriving DecidableEq, Repr

/-- § 354 Abs 3 Z 1: Ist das Motiv ein Anfechtungsgrund? lit i erst seit 1. Juli 2022 in der heutigen Fassung.
    @key 20011524/p354/abs3/satz1
    @key 20011524/p354/abs3/z1/satz1
    @key 20011524/p354/abs3/z1/lita
    @key 20011524/p354/abs3/z1/litb
    @key 20011524/p354/abs3/z1/litc
    @key 20011524/p354/abs3/z1/litd
    @key 20011524/p354/abs3/z1/lite
    @key 20011524/p354/abs3/z1/litf
    @key 20011524/p354/abs3/z1/litg
    @key 20011524/p354/abs3/z1/lith
    @key 20011524/p354/abs3/z1/liti
    @key 20011524/p354/abs3/z1/s1 -/
def lag_motivGrund (m : Motiv) (tag : Datum) : Wertung :=
  if m == .sicherheitsvertrauenOderPraevention && Datum.lt tag ⟨2022, 7, 1⟩ then .offen else .ja

/-- § 354 Abs 8: Greift das Motiv durch? Glaubhaft zu machen; abzuweisen, wenn ein anderes Motiv der Arbeitgeberin wahrscheinlicher ausschlaggebend war.
    @key 20011524/p354/abs8/satz1
    @key 20011524/p354/abs8/satz2 -/
def lag_motivErfolg (glaubhaft anderesMotivWahrscheinlicher : Wertung) : Wertung := glaubhaft.und anderesMotivWahrscheinlicher.nicht

/-- § 354 Abs 3 Z 2: Sind die sechs Monate erreicht? Am Tag vor dem halbjährlichen Gedenktag ist es offen.
    @key 20011524/p354/abs3/z2/satz1 -/
def lag_sechsMonate (beginn kuendigung : Datum) : Wertung :=
  if Datum.le (beginn.plusMonate 6) kuendigung then .ja
  else if Datum.le (beginn.plusMonate 6) kuendigung.folgetag then .offen else .nein

/-- § 354 Abs 4 Satz 1: Zählt der Umstand in der Person? Hat er seine Ursache im höheren Alter einer langjährig Beschäftigten, nur bei erheblichem Nachteil. Ob Satz 3 (Einstellung ab 50) auch hier gilt,
    spielt kaum eine Rolle, weil die Beschäftigung ohnehin langjährig sein muss.
    @key 20011524/p354/abs4/satz1 -/
def lag_personGrund (personRechtfertigt aelter langjaehrig ursacheAlter erheblichNachteilig : Wertung) : Wertung :=
  personRechtfertigt.und (((aelter.und langjaehrig).und ursacheAlter).nicht.oder erheblichNachteilig)

/-- § 354 Abs 4 Satz 2 und 3: Ist die lange Beschäftigung und die schwere Wiedereingliederung besonders zu berücksichtigen? Wer bei der Einstellung 50 war, erst ab zwei vollendeten Beschäftigungsjahren.
    @key 20011524/p354/abs4/satz2
    @key 20011524/p354/abs4/satz3 -/
def lag_altersschutz (aelter : Wertung) (bei50Eingestellt : Bool) (vollendeteJahre : Nat) : Wertung :=
  if bei50Eingestellt && decide (vollendeteJahre < 2) then .nein else aelter

/-- § 354 Abs 3 Z 2 und Abs 5: Ist die Kündigung sozial ungerechtfertigt? Sechs Monate, Beeinträchtigung wesentlicher Interessen, und keine Rechtfertigung. Umstände in der Person rechtfertigen
    immer; betriebliche Gründe nicht, wenn der Betriebsrat widersprochen hat und der Vergleich sozialer Gesichtspunkte eine größere Härte ergibt.
    @key 20011524/p354/abs3/z2/satz2
    @key 20011524/p354/abs3/z2/lita
    @key 20011524/p354/abs3/z2/litb
    @key 20011524/p354/abs3/z2/s1
    @key 20011524/p354/abs5 -/
def lag_sozialwidrig (sechsMonate beeintraechtigt personGrund betriebsGrund widersprochen groessereHaerte : Wertung) : Wertung :=
  (sechsMonate.und beeintraechtigt).und (personGrund.nicht.und (betriebsGrund.und (widersprochen.und groessereHaerte).nicht).nicht)

/-- § 354 Abs 3 und 9: Kann die Kündigung angefochten werden? Die Zustimmung des Betriebsrates schließt nur Z 2 aus.
    @key 20011524/p354/abs9 -/
def lag_anfechtbar (motivErfolg sozialwidrig : Wertung) (betriebsratZugestimmt : Bool) : Wertung :=
  motivErfolg.oder (sozialwidrig.und (Wertung.ofBool (!betriebsratZugestimmt)))

/-- § 354 Abs 6 Satz 2: Ficht der Betriebsrat rechtzeitig an? Nur nach Widerspruch und auf Verlangen, zwei Wochen ab Verständigung vom Ausspruch.
    @key 20011524/p354/abs6/satz1
    @key 20011524/p354/abs6/satz2 -/
def lag_anfechtungBetriebsrat (br : BrStellung) (verlangt : Bool) (verstaendigungVomAusspruch klage : Datum) : Wertung :=
  if br == .widerspruch && verlangt then Betriebsuebergang.abBis verstaendigungVomAusspruch (verstaendigungVomAusspruch.plusTage 14) klage
  else .nein

/-- Beginn der Eigenfrist nach Ablauf der Frist des Betriebsrats: die frühere und die spätere Lesart des Endes bei freiem letzten Tag. -/
def lag_brFristEnden (verstaendigung : Datum) : Datum × Datum :=
  let e := Regel.zivilrecht.ende (argKalender .offen) (verstaendigung.plusTage 14).toTag
  (Datum.ofTag e.frueh, Datum.ofTag e.spaet)

/-- § 354 Abs 6 Satz 3 bis 6: Klagt die Arbeitnehmerin rechtzeitig selbst? Nach einem Widerspruch nur, wenn sie die Anfechtung vom Betriebsrat verlangt hat und er nicht klagt
    (OGH RS0133000 zum ArbVG).
    @key 20011524/p354/abs6/satz3
    @key 20011524/p354/abs6/satz4
    @key 20011524/p354/abs6/satz6 -/
def lag_anfechtungArbeitnehmer (br : BrStellung) (verlangt betriebsratKlagt : Bool) (verstaendigungVomAusspruch zugang klage : Datum) : Wertung :=
  match br with
  | .widerspruch =>
    if !verlangt || betriebsratKlagt then .nein
    else
      let (f, s) := lag_brFristEnden verstaendigungVomAusspruch
      let a := Betriebsuebergang.abBis f (f.plusTage 14) klage
      let b := Betriebsuebergang.abBis s (s.plusTage 14) klage
      if a = b then a else .offen
  | .zustimmung | .keineStellungnahme => Betriebsuebergang.abBis zugang (zugang.plusTage 14) klage

/-- § 354 Abs 6 Satz 5: Wirkt die Klagsrücknahme des Betriebsrats am Tag `heute`? Ohne Zustimmung erst, wenn die Verständigte nicht binnen 14 Tagen eintritt;
    bis dahin nicht. Ein späterer Eintritt als `heute` zählt noch nicht.
    @key 20011524/p354/abs6/satz5 -/
def lag_klagsruecknahmeWirkt (zugestimmt : Bool) (verstaendigt : Datum) (eingetreten : Option Datum) (heute : Datum) : Wertung :=
  if zugestimmt then .ja
  else match eingetreten with
    | some t => (Elternkarenz.bisZum (verstaendigt.plusTage 14) (if Datum.le t heute then t else heute)).nicht
    | none => (Elternkarenz.bisZum (verstaendigt.plusTage 14) heute).nicht

/-- § 355 Abs 1: Wurde die Entlassung binnen drei Arbeitstagen nach der Verständigung beraten? Vor der Verständigung `offen`.
    @key 20011524/p355/abs1 -/
def lag_entlassungBeratungRechtzeitig (istArbeitstag : Datum → Bool) (verstaendigt beraten : Datum) : Wertung :=
  if Datum.lt beraten verstaendigt then .offen else .ofBool (Datum.le beraten (PersonelleMitwirkung.lag_arbeitstagNach istArbeitstag verstaendigt 3))

/-- § 355 Abs 2: Ist die Entlassung anfechtbar? Ein Grund des § 354 Abs 3, und kein Entlassungsgrund; Z 2 nicht nach Zustimmung.
    @key 20011524/p355/abs2/satz1
    @key 20011524/p355/abs2/satz2 -/
def lag_entlassungAnfechtbar (motivErfolg sozialwidrig entlassungsgrundGesetzt : Wertung) (betriebsratZugestimmt : Bool) : Wertung :=
  entlassungsgrundGesetzt.nicht.und (lag_anfechtbar motivErfolg sozialwidrig betriebsratZugestimmt)

/-- § 356 Abs 1: Betriebsrat zu errichten, aber keiner da: Klage binnen zwei Wochen nach Zugang der Kündigung oder Entlassung.
    @key 20011524/p356/abs1/satz1 -/
def lag_anfechtungOhneBetriebsrat (zugang klage : Datum) : Wertung := Betriebsuebergang.abBis zugang (zugang.plusTage 14) klage

/-- § 356 Abs 2: Kein Betriebsrat zu bestellen: Klage binnen vier Wochen, wenn die Kündigung offensichtlich wegen Koalitionsrecht oder Interessenvertretung erfolgte.
    @key 20011524/p356/abs2/satz1 -/
def lag_anfechtungOhneErrichtungspflicht (offensichtlichWegenKoalition : Wertung) (zugang klage : Datum) : Wertung :=
  offensichtlichWegenKoalition.und (Betriebsuebergang.abBis zugang (zugang.plusTage 28) klage)

/-! ## Sätze -/

/-- Fristränder: jeweils der letzte Tag (Dienstag, 8. Juni 2027) und Kündigung am Tag der Verständigung. -/
theorem lag_fristen_raender :
    lag_vorverfahrenUnwirksam true (some ⟨2027, 6, 7⟩) true ⟨2027, 6, 7⟩ = .nein ∧
    lag_anfechtungBetriebsrat .widerspruch true ⟨2027, 6, 8⟩ ⟨2027, 6, 22⟩ = .ja ∧
    lag_brFristEnden ⟨2027, 6, 8⟩ = (⟨2027, 6, 22⟩, ⟨2027, 6, 22⟩) ∧
    lag_anfechtungArbeitnehmer .widerspruch true false ⟨2027, 6, 8⟩ ⟨2027, 6, 8⟩ ⟨2027, 7, 6⟩ = .ja ∧
    lag_anfechtungArbeitnehmer .widerspruch true false ⟨2027, 6, 8⟩ ⟨2027, 6, 8⟩ ⟨2027, 7, 7⟩ = .nein ∧
    lag_anfechtungArbeitnehmer .keineStellungnahme false false ⟨2027, 6, 8⟩ ⟨2027, 6, 8⟩ ⟨2027, 6, 22⟩ = .ja ∧
    lag_klagsruecknahmeWirkt false ⟨2027, 6, 8⟩ (some ⟨2027, 6, 22⟩) ⟨2027, 6, 26⟩ = .nein ∧
    lag_klagsruecknahmeWirkt false ⟨2027, 6, 8⟩ (some ⟨2027, 6, 23⟩) ⟨2027, 6, 26⟩ = .ja ∧
    lag_klagsruecknahmeWirkt false ⟨2027, 6, 8⟩ (some ⟨2027, 6, 16⟩) ⟨2027, 6, 16⟩ = .nein ∧
    lag_klagsruecknahmeWirkt false ⟨2027, 6, 8⟩ none ⟨2027, 6, 22⟩ = .nein ∧
    lag_anfechtungOhneBetriebsrat ⟨2027, 6, 8⟩ ⟨2027, 6, 22⟩ = .ja ∧
    lag_anfechtungOhneErrichtungspflicht .ja ⟨2027, 6, 8⟩ ⟨2027, 7, 6⟩ = .ja := by decide +kernel

/-- Endet die Frist des Betriebsrats am Karfreitag (26. März 2027), ist die Verschiebung offen: die Eigenfrist beginnt am 26. oder am 30. März; dazwischen ist das Ergebnis `offen`. -/
theorem lag_karfreitag :
    lag_brFristEnden ⟨2027, 3, 12⟩ = (⟨2027, 3, 26⟩, ⟨2027, 3, 30⟩) ∧
    lag_anfechtungArbeitnehmer .widerspruch true false ⟨2027, 3, 12⟩ ⟨2027, 3, 12⟩ ⟨2027, 4, 13⟩ = .offen := by decide +kernel


/-- Kündigung vor Ablauf der acht Tage ist unwirksam; mit Stellungnahme nicht mehr. Verständigung am Montag, 7. Juni 2027. -/
theorem lag_vorverfahren_grenzen :
    lag_vorverfahrenUnwirksam true (some ⟨2027, 6, 7⟩) false ⟨2027, 6, 15⟩ = .ja ∧
    lag_vorverfahrenUnwirksam true (some ⟨2027, 6, 7⟩) false ⟨2027, 6, 16⟩ = .nein ∧
    lag_vorverfahrenUnwirksam true (some ⟨2027, 6, 7⟩) true ⟨2027, 6, 8⟩ = .nein ∧
    lag_vorverfahrenUnwirksam true (some ⟨2027, 6, 7⟩) true ⟨2027, 6, 6⟩ = .ja ∧
    lag_vorverfahrenUnwirksam true none true ⟨2027, 6, 26⟩ = .ja ∧
    lag_vorverfahrenUnwirksam false none false ⟨2027, 6, 26⟩ = .nein ∧
    lag_vorverfahrenUnwirksam true (some ⟨2027, 6, 11⟩) false ⟨2027, 6, 21⟩ = .ja ∧
    lag_vorverfahrenUnwirksam true (some ⟨2027, 6, 11⟩) false ⟨2027, 6, 22⟩ = .nein := by decide +kernel

/-- Anfechtungsgründe und Sozialwidrigkeit: sechs Monate, Vergleich nur bei Widerspruch, Zustimmung schließt Z 2 aus, nicht Z 1. -/
theorem lag_anfechtungsgruende :
    lag_motivGrund .sicherheitsvertrauenOderPraevention ⟨2022, 6, 30⟩ = .offen ∧ lag_motivGrund .sicherheitsvertrauenOderPraevention ⟨2022, 7, 1⟩ = .ja ∧
    lag_motivGrund .ansprueche ⟨2021, 8, 1⟩ = .ja ∧ lag_motivErfolg .ja .ja = .nein ∧ lag_motivErfolg .ja .nein = .ja ∧
    lag_sechsMonate ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .ja ∧ lag_sechsMonate ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = .offen ∧
    lag_sechsMonate ⟨2027, 3, 1⟩ ⟨2027, 8, 30⟩ = .nein ∧
    lag_personGrund .ja .ja .ja .ja .nein = .nein ∧ lag_personGrund .ja .ja .ja .ja .ja = .ja ∧ lag_personGrund .ja .nein .ja .ja .nein = .ja ∧
    lag_altersschutz .ja true 1 = .nein ∧ lag_altersschutz .ja true 2 = .ja ∧ lag_altersschutz .ja false 0 = .ja ∧
    lag_sozialwidrig .ja .ja .nein .nein .nein .nein = .ja ∧ lag_sozialwidrig .ja .ja .nein .ja .nein .ja = .nein ∧
    lag_sozialwidrig .ja .ja .nein .ja .ja .ja = .ja ∧ lag_sozialwidrig .ja .ja .ja .ja .ja .ja = .nein ∧
    lag_sozialwidrig .ja .ja .nein .ja .ja .nein = .nein ∧ lag_sozialwidrig .ja .ja .ja .nein .nein .nein = .nein ∧
    lag_sozialwidrig .nein .ja .nein .nein .nein .nein = .nein ∧
    lag_anfechtbar .nein .ja true = .nein ∧ lag_anfechtbar .ja .nein true = .ja ∧ lag_anfechtbar .nein .ja false = .ja ∧
    lag_entlassungAnfechtbar .ja .nein .ja false = .nein ∧ lag_entlassungAnfechtbar .ja .nein .nein true = .ja ∧
    lag_entlassungAnfechtbar .nein .ja .nein true = .nein := by decide +kernel

/-- Fristen: Betriebsrat zwei Wochen ab Verständigung, Arbeitnehmerin danach zwei Wochen; sonst zwei Wochen ab Zugang; ohne Errichtungspflicht vier Wochen. -/
theorem lag_anfechtungsfristen :
    lag_anfechtungBetriebsrat .widerspruch true ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ = .ja ∧
    lag_anfechtungBetriebsrat .widerspruch true ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ = .nein ∧
    lag_anfechtungBetriebsrat .widerspruch false ⟨2027, 6, 7⟩ ⟨2027, 6, 8⟩ = .nein ∧
    lag_anfechtungBetriebsrat .widerspruch true ⟨2027, 6, 7⟩ ⟨2027, 6, 6⟩ = .offen ∧
    lag_brFristEnden ⟨2027, 6, 7⟩ = (⟨2027, 6, 21⟩, ⟨2027, 6, 21⟩) ∧
    lag_anfechtungArbeitnehmer .widerspruch true false ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ ⟨2027, 7, 5⟩ = .ja ∧
    lag_anfechtungArbeitnehmer .widerspruch true false ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ ⟨2027, 7, 7⟩ = .nein ∧
    lag_anfechtungArbeitnehmer .widerspruch true false ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ ⟨2027, 6, 28⟩ = .ja ∧
    lag_anfechtungArbeitnehmer .widerspruch true false ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ ⟨2027, 6, 20⟩ = .offen ∧
    lag_anfechtungArbeitnehmer .widerspruch false false ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ ⟨2027, 6, 28⟩ = .nein ∧
    lag_anfechtungArbeitnehmer .widerspruch true true ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ ⟨2027, 6, 28⟩ = .nein ∧
    lag_anfechtungArbeitnehmer .keineStellungnahme false false ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ = .ja ∧
    lag_anfechtungArbeitnehmer .zustimmung false false ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ = .nein ∧
    lag_anfechtungOhneBetriebsrat ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ = .ja ∧ lag_anfechtungOhneBetriebsrat ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ = .nein ∧
    lag_anfechtungOhneErrichtungspflicht .ja ⟨2027, 6, 7⟩ ⟨2027, 7, 5⟩ = .ja ∧
    lag_anfechtungOhneErrichtungspflicht .ja ⟨2027, 6, 7⟩ ⟨2027, 7, 6⟩ = .nein ∧
    lag_anfechtungOhneErrichtungspflicht .nein ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ = .nein := by decide +kernel

/-- Rücknahme ohne Zustimmung und Beratung nach Entlassung (drei Arbeitstage; Verständigung Freitag, 11. Juni 2027; bei Samstagsarbeit endet die Frist auch an einem Samstag). -/
theorem lag_ruecknahme_und_beratung :
    lag_klagsruecknahmeWirkt true ⟨2027, 6, 7⟩ none ⟨2027, 6, 8⟩ = .ja ∧
    lag_klagsruecknahmeWirkt false ⟨2027, 6, 7⟩ none ⟨2027, 6, 21⟩ = .nein ∧
    lag_klagsruecknahmeWirkt false ⟨2027, 6, 7⟩ none ⟨2027, 6, 22⟩ = .ja ∧
    lag_klagsruecknahmeWirkt false ⟨2027, 6, 7⟩ (some ⟨2027, 6, 16⟩) ⟨2027, 6, 26⟩ = .nein ∧
    lag_klagsruecknahmeWirkt false ⟨2027, 6, 7⟩ (some ⟨2027, 6, 23⟩) ⟨2027, 6, 26⟩ = .ja ∧
    lag_klagsruecknahmeWirkt false ⟨2027, 6, 7⟩ (some ⟨2027, 6, 16⟩) ⟨2027, 6, 11⟩ = .nein ∧
    lag_klagsruecknahmeWirkt false ⟨2027, 6, 7⟩ (some ⟨2027, 6, 30⟩) ⟨2027, 6, 22⟩ = .ja ∧
    lag_entlassungBeratungRechtzeitig PersonelleMitwirkung.lag_montagBisFreitag ⟨2027, 6, 11⟩ ⟨2027, 6, 16⟩ = .ja ∧
    lag_entlassungBeratungRechtzeitig PersonelleMitwirkung.lag_montagBisFreitag ⟨2027, 6, 11⟩ ⟨2027, 6, 17⟩ = .nein ∧
    lag_entlassungBeratungRechtzeitig PersonelleMitwirkung.lag_montagBisFreitag ⟨2027, 6, 11⟩ ⟨2027, 6, 10⟩ = .offen ∧
    lag_entlassungBeratungRechtzeitig PersonelleMitwirkung.lag_montagBisFreitag ⟨2027, 6, 11⟩ ⟨2027, 6, 11⟩ = .ja ∧
    lag_entlassungBeratungRechtzeitig (fun d => d.wochentag < 6) ⟨2027, 6, 9⟩ ⟨2027, 6, 12⟩ = .ja ∧
    lag_entlassungBeratungRechtzeitig (fun d => d.wochentag < 6) ⟨2027, 6, 9⟩ ⟨2027, 6, 14⟩ = .nein := by decide +kernel

end AustrianLawLean.LAG.Kuendigungsanfechtung
