import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KAKuG.Spitalsaufenthalt

/-!
# Spitalsrechnung: Was die Gebühr umfasst, Aufzahlungen, Vorauszahlung, Verzugszinsen (§§ 27, 28, 30, 32 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 27 (`NOR40060874`), § 28 (`NOR40060879`), § 30 (`NOR40060881`), § 32 (`NOR40060882`), § 40 (`NOR40211933`).

* **Alles in einer Gebühr:** In der allgemeinen Klasse sind alle Leistungen des Spitals abgegolten. Ausgenommen sind etwa der Transport, die Bestattung und Extras ohne medizinischen Zusammenhang, die der Patient ausdrücklich verlangt.
* **Kein anderes Entgelt:** Mehr als das gesetzlich Vorgesehene darf das Spital weder vom Patienten noch von Angehörigen verlangen.
* **Vorauszahlung:** Das Land kann sie erlauben, aber nur von zahlungsfähigen Patienten und für höchstens 30 Tage, beim Kostenbeitrag für höchstens 28.
* **Verzugszinsen:** Sie sind erst nach sechs Wochen möglich.
* **Private Spitäler:** Für gemeinnützige gelten §§ 27, 28 Abs 3 und 4 und § 32 ebenso (§ 40 Abs 1 lit d), § 30 nicht. Für andere private nennt § 40 nichts davon, das Ergebnis ist `offen`.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** Alle vier Paragrafen gelten in dieser Fassung seit 31. Dezember 2004. Frühere Zeiten sind nicht geprüft.

Der Kostenbeitrag je Spitalstag steht in `KAKuG/Kostenbeitrag.lean`, wer die Rechnung bezahlt in `KAKuG/Finanzierung.lean`.

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu `KAKuG §27`, `§28`, `§30`, `§32` und `§40`, dazu Entscheidungstexte im Volltext.

* **VwGH 29. 6. 2023, Ro 2022/11/0007:** Beiträge für die Ambulanz (§ 27 Abs 4 Z 3) sind nur für Personen möglich, die nicht sozialversichert sind. Für Versicherte zahlt der Landesgesundheitsfonds pauschal.
* **OGH 17. 11. 2026, 10 ObS 97/26a, und 25. 8. 2026, 10 ObS 66/26t:** § 27 regelt, was das Spital vom Patienten verlangen darf. Ob die Sozialversicherung eine Prothese bezahlt, richtet sich nach ihren eigenen Gesetzen. Im zweiten Fall musste die Unfallversicherung eine im Knochen verankerte Beinprothese bezahlen.
* **OGH RS0130377 (7 Ob 51/15y):** Das Arzthonorar in der Sonderklasse ist kein weiteres Entgelt nach § 27 Abs 4 Z 1, es beruht auf einem Vertrag mit dem Arzt. War der Primar die ganze Zeit auf Urlaub, steht ihm nichts zu.
* **OGH RS0125762 (2 Ob 178/09d, 9 Ob 19/18m):** In Tirol gehört die Forderung eines öffentlichen Spitals gegen den Patienten nicht vor das ordentliche Gericht. Das gilt auch bei Ausländern und gegen die Erben des Patienten.

## Zweifel

* **Tag der Vorschreibung:** § 32 sagt nicht, ob das Datum der Rechnung oder ihr Zugang zählt. Der Tag ist eine Eingabe.
* **Ende der sechs Wochen an einem freien Tag:** Ob es sich auf den nächsten Werktag verschiebt, sagt § 32 nicht. Dazwischen ist das Ergebnis `offen`.
* **Bestattung:** Sie ist in der Gebühr nicht enthalten. Bei den Kosten, die das Land regeln soll, ist sie ausgenommen. Ob das Spital sie verrechnen darf, ist `offen`.
* **Rückstand ohne Bestätigung der Behörde:** § 30 Abs 3 verlangt die Vollstreckung im Verwaltungsweg nur mit Bestätigung. Was ohne sie gilt, ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p28/abs1/satz1: Kostendeckende Berechnung durch das Spital, reine Buchhaltung.
* @nicht-modelliert 10010285/p28/abs1/satz3: Kundmachung des Punktesystems, Pflicht ohne Bedingung für den Einzelfall.
* @nicht-modelliert 10010285/p28/abs1/satz4: Festsetzung durch die Landesregierung nach Ausstattung und Wirtschaftlichkeit. Die Beträge stehen in den Landesgesetzblättern.
* @nicht-modelliert 10010285/p28/abs1/satz5: Inhalt der Kundmachung.
* @nicht-modelliert 10010285/p30/abs1: Auftrag an das Land, das Eintreiben zu regeln. Wie das Land gegen Dritte vorgehen lässt, steht in seinem Gesetz.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 27, 28, 30, 32 KAKuG: Was die Spitalsgebühr umfasst, Aufzahlungen, Begleitperson, Vorauszahlung, Eintreibung, Verzugszinsen, VwGH Ro 2022/11/0007, OGH 10 ObS 97/26a | `gebuehr_umfasst_alles`, `kein_anderes_entgelt`, `begleitperson_zahlt`, `verzugszinsen_nach_sechs_wochen`

namespace AustrianLawLean.KAKuG.Gebuehren

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung Grundlagen.Fristende

/-- Um welches Spital es geht. -/
inductive Spital where
  | oeffentlich
  /-- Privat und gemeinnützig nach § 16. -/
  | gemeinnuetzig
  /-- Privat und auf Gewinn gerichtet oder sonst nicht gemeinnützig. -/
  | sonstigesPrivat
  deriving DecidableEq, Repr

/-- § 40 Abs 1 lit d: Gelten §§ 27, 27a, 28 Abs 3 und 4 und § 32 für dieses Spital?
    * @key 10010285/p40/abs1/litd -/
def gebuehrenregelnGelten : Spital → Bool
  | .oeffentlich | .gemeinnuetzig => true
  | .sonstigesPrivat => false

/-! ## Was die Gebühr umfasst (§ 27 Abs 1 bis 3) -/

/-- Leistung während eines Spitalsaufenthalts. -/
inductive Leistung where
  /-- Behandlung, Pflege, Medikamente, Unterkunft und alles, was unten nicht steht. -/
  | uebliche
  /-- Transport ins Spital oder aus dem Spital. -/
  | transport
  /-- Zahnersatz. `wegenBehandlung`: Er hängt mit der Behandlung in diesem Spital zusammen. -/
  | zahnersatz (wegenBehandlung : Wertung)
  /-- Prothese oder anderes orthopädisches Hilfsmittel. `therapeutisch`: Es ist ein therapeutischer Behelf. -/
  | orthopaedischesHilfsmittel (therapeutisch : Wertung)
  | bestattung
  /-- Extra. `medizinischerZusammenhang`: Es hängt mit den medizinischen Leistungen zusammen. `ausdruecklichVerlangt`: Der Patient hat es ausdrücklich verlangt. -/
  | extra (medizinischerZusammenhang : Wertung) (ausdruecklichVerlangt : Bool)
  deriving DecidableEq, Repr

/-- § 27 Abs 1 und 2: Ist die Leistung in der allgemeinen Klasse mit der Gebühr abgegolten?
    * @key 10010285/p27/abs1
    * @key 10010285/p27/abs2/satz1
    * @key 10010285/p27/abs2/satz2 -/
def abgegolten (s : Spital) (l : Leistung) : Wertung :=
  if gebuehrenregelnGelten s then (match l with
    | .uebliche => .ja
    | .transport | .bestattung => .nein
    | .zahnersatz zusammenhang => zusammenhang
    | .orthopaedischesHilfsmittel therapeutisch => therapeutisch
    | .extra zusammenhang verlangt => oder zusammenhang (ofBool (!verlangt)))
  else .offen

/-- **Alles in einer Gebühr:** Übliche Leistungen sind abgegolten, Transport und Bestattung nicht. Zahnersatz und Prothesen gehören nur dazu, wenn sie mit der Behandlung zusammenhängen oder therapeutische Behelfe sind. -/
theorem gebuehr_umfasst_alles :
    [Spital.oeffentlich, .gemeinnuetzig].all (fun s => abgegolten s .uebliche == .ja && abgegolten s .transport == .nein && abgegolten s .bestattung == .nein && abgegolten s (.zahnersatz .ja) == .ja && abgegolten s (.zahnersatz .nein) == .nein && abgegolten s (.orthopaedischesHilfsmittel .ja) == .ja && abgegolten s (.orthopaedischesHilfsmittel .nein) == .nein) = true ∧
    abgegolten .sonstigesPrivat .uebliche = .offen := by decide

/-- **Extras:** Extra kostet es nur, wenn es mit der Behandlung nichts zu tun hat und der Patient es ausdrücklich verlangt hat. -/
theorem extras_nur_auf_verlangen :
    abgegolten .oeffentlich (.extra .nein true) = .nein ∧ abgegolten .oeffentlich (.extra .nein false) = .ja ∧ abgegolten .oeffentlich (.extra .ja true) = .ja := by decide

/-- Kosten des Spitals bei der Berechnung der Gebühr. -/
inductive Kosten where
  | laufenderBetrieb
  /-- Errichtung, Umgestaltung oder Erweiterung. -/
  | bau
  /-- Abschreibung vom Wert der Liegenschaften. -/
  | abschreibungLiegenschaften
  | pensionen
  /-- Mehraufwand der Universitätskliniken (§ 55). -/
  | klinischerMehraufwand
  deriving DecidableEq, Repr

/-- § 27 Abs 3: Darf ein öffentliches oder gemeinnütziges Spital diese Kosten in die Gebühr einrechnen? Den laufenden Betrieb soll die Gebühr decken (§ 28 Abs 1 Satz 1).
    * @key 10010285/p27/abs3 -/
def einrechnen (s : Spital) (k : Kosten) : Wertung :=
  if gebuehrenregelnGelten s then ofBool (k == .laufenderBetrieb) else .offen

/-- **Neubau und Pensionen zahlt nicht der Patient:** Diese Kosten dürfen nicht in die Gebühr einfließen. -/
theorem bau_nicht_in_der_gebuehr :
    einrechnen .oeffentlich .laufenderBetrieb = .ja ∧
    [Kosten.bau, .abschreibungLiegenschaften, .pensionen, .klinischerMehraufwand].all (fun k => einrechnen .sonstigesPrivat k == .offen && einrechnen .oeffentlich k == .nein && einrechnen .gemeinnuetzig k == .nein) = true := by decide

/-! ## Weitere Entgelte (§ 27 Abs 4 bis 6) -/

/-- Was das Spital zusätzlich zur Gebühr verlangt. -/
inductive Entgelt where
  /-- Entgelt für die Sonderklasse (Z 1). -/
  | sonderklasse
  /-- Hebamme, die nicht im Spital angestellt ist (Z 2). -/
  | fremdeHebamme
  /-- Beitrag für die Ambulanz (Z 3). `zahltFonds`: Der Landesgesundheitsfonds gilt die Leistung ab, so bei Sozialversicherten im Fondsspital. -/
  | ambulanz (zahltFonds : Bool)
  /-- Transport, Zahnersatz, Hilfsmittel oder Extra, soweit nicht abgegolten (Z 4). -/
  | nichtAbgegolten
  | bestattung
  /-- Kostenbeitrag nach § 27a. -/
  | kostenbeitrag
  /-- Etwas anderes, etwa eine Gebühr für ein früheres Bett. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 27 Abs 4 und 5: Darf das Spital dieses Entgelt vom Patienten oder von Angehörigen verlangen? `landSiehtVor`: Das Landesgesetz sieht dieses Entgelt vor, und seine Voraussetzungen sind erfüllt. Arzthonorare nach § 46 sind nicht erfasst.
    * @key 10010285/p27/abs4/satz1
    * @key 10010285/p27/abs4/z1
    * @key 10010285/p27/abs4/z2
    * @key 10010285/p27/abs4/z3
    * @key 10010285/p27/abs4/z4
    * @key 10010285/p27/abs5 -/
def darfVerlangen (s : Spital) (landSiehtVor : Bool) (e : Entgelt) : Wertung :=
  if gebuehrenregelnGelten s then (match e with
    | .sonderklasse | .fremdeHebamme | .nichtAbgegolten | .kostenbeitrag => ofBool landSiehtVor
    | .ambulanz zahltFonds => ofBool (landSiehtVor && !zahltFonds)
    | .bestattung => .offen
    | .anderes => .nein)
  else .offen

/-- **Kein anderes Entgelt:** Was kein Gesetz vorsieht, darf das Spital nicht verlangen. -/
theorem kein_anderes_entgelt :
    [Spital.oeffentlich, .gemeinnuetzig].all (fun s => [true, false].all fun land => darfVerlangen s land .anderes == .nein) = true ∧
    [Entgelt.sonderklasse, .fremdeHebamme, .nichtAbgegolten, .kostenbeitrag, .ambulanz false].all (fun e => darfVerlangen .oeffentlich true e == .ja && darfVerlangen .oeffentlich false e == .nein) = true ∧
    darfVerlangen .oeffentlich true .bestattung = .offen ∧ darfVerlangen .sonstigesPrivat false .anderes = .offen := by decide

/-- **Ambulanz für Versicherte:** Zahlt der Landesgesundheitsfonds, darf das Spital dafür keinen Beitrag verlangen, auch nicht mit einem Landesgesetz. -/
theorem ambulanz_fuer_versicherte_ohne_beitrag :
    darfVerlangen .oeffentlich true (.ambulanz true) = .nein := by decide

/-- Wen das Spital mit dem Patienten aufgenommen hat. -/
inductive Begleitperson where
  /-- Säugling mit Mutter oder anderer Begleitperson, oder Mutter mit Säugling, wenn es nur gemeinsam geht (§ 23 Abs 2 Satz 1). -/
  | saeuglingNurGemeinsam
  /-- Andere Begleitperson. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 27 Abs 6: Darf das Spital für die Begleitperson diesen Betrag verlangen? `kosten`: Was ihre Unterbringung das Spital kostet, in derselben Einheit wie `betrag`. `landSiehtVor`: Das Landesgesetz regelt so ein Entgelt (§ 30 Abs 1). In der Sonderklasse ist jeder Betrag über 0 `offen`: Für sonstige Begleitpersonen nennt Abs 6 dort keine Grenze, für den Säugling schließt er nur eine zweite Gebühr aus, nicht weitere Entgelte (Abs 4 Z 1).
    * @key 10010285/p27/abs6/satz1
    * @key 10010285/p27/abs6/satz2 -/
def fuerBegleitperson (s : Spital) (landSiehtVor allgemeineKlasse : Bool) (b : Begleitperson) (kosten betrag : Nat) : Wertung :=
  if gebuehrenregelnGelten s then
    if betrag == 0 then .ja
    else if allgemeineKlasse then (match b with
      | .saeuglingNurGemeinsam => .nein
      | .sonstige => ofBool (landSiehtVor && decide (betrag ≤ kosten)))
    else .offen
  else .offen

/-- **Begleitperson:** In der allgemeinen Klasse gibt es für Säugling und Mutter nur eine Gebühr, andere Begleitpersonen zahlen höchstens, was ihre Unterbringung kostet. Beispiel mit Kosten von 40 Euro. -/
theorem begleitperson_zahlt :
    fuerBegleitperson .oeffentlich true true .saeuglingNurGemeinsam 40 1 = .nein ∧ fuerBegleitperson .oeffentlich true true .saeuglingNurGemeinsam 40 0 = .ja ∧
    fuerBegleitperson .oeffentlich true true .sonstige 40 40 = .ja ∧ fuerBegleitperson .oeffentlich true true .sonstige 40 41 = .nein ∧
    fuerBegleitperson .oeffentlich false true .sonstige 40 40 = .nein ∧ fuerBegleitperson .oeffentlich false true .sonstige 40 0 = .ja ∧
    [Begleitperson.saeuglingNurGemeinsam, .sonstige].all (fun b => fuerBegleitperson .oeffentlich true false b 40 1 == .offen && fuerBegleitperson .oeffentlich true false b 40 0 == .ja) = true ∧ fuerBegleitperson .sonstigesPrivat true true .sonstige 40 40 = .offen := by decide

/-! ## Höhe der Gebühr (§ 28) -/

/-- § 28 Abs 1 Satz 2: LKF-Gebühr, also Punkte des Falls mal Wert je Punkt. LKF heißt leistungsorientierte Krankenanstaltenfinanzierung. Den Wert legt die Landesregierung fest, hier in Cent.
    * @key 10010285/p28/abs1/satz2 -/
def lkfGebuehrCent (punkte centJePunkt : Nat) : Nat := punkte * centJePunkt

/-- **Rechenbeispiel:** 2 500 Punkte zu angenommenen 1,20 Euro ergeben 3 000 Euro. -/
theorem lkf_beispiel : lkfGebuehrCent 2500 120 = 300000 := by decide

/-- § 28 Abs 3: Sind die Gebühren gleichartiger Spitäler dieser Art in derselben Gemeinde einheitlich festgesetzt?
    * @key 10010285/p28/abs3 -/
def einheitlichFestgesetzt (s : Spital) (gebuehren : List Nat) : Wertung :=
  if gebuehrenregelnGelten s then ofBool (gebuehren.all (fun g => gebuehren.all (· == g))) else .offen

/-- **Gleiche Spitäler, gleiche Gebühr:** Schon ein abweichendes Spital in der Gemeinde verletzt die Regel. -/
theorem gleiche_spitaeler_gleiche_gebuehr :
    einheitlichFestgesetzt .oeffentlich [900, 900, 900] = .ja ∧ einheitlichFestgesetzt .oeffentlich [900, 900, 901] = .nein ∧ einheitlichFestgesetzt .sonstigesPrivat [900, 900, 900] = .offen := by decide

/-- § 28 Abs 4: Ist die Gebühr eines öffentlichen oder gemeinnützigen Spitals hoch genug? `gebietskoerperschaft`: Bund, Land oder Gemeinde verwaltet es, dann nennt Abs 4 keine Untergrenze. `vergleich`: Gebühr des nächstgelegenen öffentlichen Spitals einer Gebietskörperschaft, das die Landesregierung als gleichartig oder annähernd gleichwertig festgestellt hat, `none` ohne solche Feststellung.
    * @key 10010285/p28/abs4/satz1
    * @key 10010285/p28/abs4/satz2 -/
def hochGenug (s : Spital) (gebietskoerperschaft : Bool) (vergleich : Option Nat) (gebuehr : Nat) : Wertung :=
  if gebietskoerperschaft || !gebuehrenregelnGelten s then .offen else match vergleich with
    | none => .offen
    | some v => ofBool (decide (v ≤ gebuehr))

/-- **Untergrenze für Ordensspitäler und andere:** Ihre Gebühr darf nicht unter der des nächsten vergleichbaren Spitals von Land oder Gemeinde liegen. -/
theorem ordensspital_nicht_billiger :
    hochGenug .oeffentlich false (some 900) 900 = .ja ∧ hochGenug .oeffentlich false (some 900) 899 = .nein ∧ hochGenug .oeffentlich false none 899 = .offen ∧ hochGenug .oeffentlich true (some 900) 899 = .offen ∧ hochGenug .sonstigesPrivat false (some 900) 899 = .offen := by decide

/-- § 28 Abs 5: Muss die Sozialversicherung die volle Gebühr zahlen, weil sie oder ein Gericht den Patienten zur Begutachtung eingewiesen hat? Bei anderen Gründen gilt § 27b, siehe `KAKuG/Finanzierung.lean`. § 40 nennt Abs 5 für private Spitäler nicht.
    * @key 10010285/p28/abs5 -/
def versicherungZahltVoll (s : Spital) (g : Spitalsaufenthalt.Grund) : Wertung :=
  if s = .oeffentlich && g == .begutachtung true then .ja else .offen

/-- **Begutachtung im Spital:** Die Gebühr zahlt die Sozialversicherung in voller Höhe. -/
theorem begutachtung_zahlt_versicherung :
    versicherungZahltVoll .oeffentlich (.begutachtung true) = .ja ∧ versicherungZahltVoll .oeffentlich (.begutachtung false) = .offen ∧ versicherungZahltVoll .oeffentlich .operation = .offen ∧ versicherungZahltVoll .gemeinnuetzig (.begutachtung true) = .offen := by decide

/-! ## Vorauszahlung, Eintreibung, Zinsen (§§ 30, 32) -/

/-- Wofür das Spital im Voraus Geld verlangt. -/
inductive Vorschuss where
  /-- Pflegegebühr oder Sondergebühr. -/
  | pflegegebuehr
  /-- Kostenbeitrag je Spitalstag (§ 27a). -/
  | kostenbeitrag
  deriving DecidableEq, Repr

/-- § 30 Abs 2: Für so viele Tage darf das Land höchstens eine Vorauszahlung vorsehen. -/
def vorschussTage : Vorschuss → Nat
  | .pflegegebuehr => 30
  | .kostenbeitrag => 28

/-- § 30 Abs 2: Darf das Spital für so viele Tage eine Vorauszahlung verlangen? `landSiehtVor`: Das Landesgesetz erlaubt sie. Für die LKF-Gebühr, die nicht nach Tagen rechnet, nennt Abs 2 keine Grenze in Tagen. § 40 nennt § 30 für private Spitäler nicht, auch nicht für gemeinnützige.
    * @key 10010285/p30/abs2 -/
def vorauszahlung (s : Spital) (landSiehtVor : Bool) (zahlungsfaehig : Wertung) (v : Vorschuss) (tage : Nat) : Wertung :=
  if s = .oeffentlich && landSiehtVor then und zahlungsfaehig (ofBool (decide (tage ≤ vorschussTage v))) else .offen

/-- **Vorauszahlung im öffentlichen Spital:** Höchstens für 30 Tage, beim Kostenbeitrag für 28, und nur von zahlungsfähigen Patienten. -/
theorem vorauszahlung_grenzen :
    vorauszahlung .oeffentlich true .ja .pflegegebuehr 30 = .ja ∧ vorauszahlung .oeffentlich true .ja .pflegegebuehr 31 = .nein ∧ vorauszahlung .oeffentlich true .ja .kostenbeitrag 28 = .ja ∧ vorauszahlung .oeffentlich true .ja .kostenbeitrag 29 = .nein ∧
    vorauszahlung .oeffentlich true .nein .pflegegebuehr 10 = .nein ∧ vorauszahlung .oeffentlich false .ja .pflegegebuehr 10 = .offen ∧ vorauszahlung .gemeinnuetzig true .ja .pflegegebuehr 10 = .offen := by decide

/-- Von wem das Spital den Rückstand eintreiben will. -/
inductive Schuldner where
  /-- Patient, nach OGH 9 Ob 19/18m (Tirol) auch sein Erbe. -/
  | patient
  /-- Jemand anderer, der zahlen muss, etwa ein Angehöriger. -/
  | dritter
  deriving DecidableEq, Repr

/-- § 30 Abs 3: Darf das Spital den Rückstand ohne Klage im Verwaltungsweg eintreiben lassen? Abs 3 nennt nur öffentliche. `bestaetigt`: Die Bezirksverwaltungsbehörde hat bestätigt, dass der Rückstandsausweis vollstreckbar ist.
    * @key 10010285/p30/abs3 -/
def verwaltungsvollstreckung (s : Spital) (sch : Schuldner) (bestaetigt : Bool) : Wertung :=
  if s = .oeffentlich && sch = .patient && bestaetigt then .ja else .offen

/-- **Eintreiben ohne Gericht:** Beim öffentlichen Spital genügt gegen den Patienten der Rückstandsausweis mit Bestätigung der Behörde. Für andere Schuldner entscheidet das Landesgesetz. -/
theorem eintreiben_ohne_gericht :
    verwaltungsvollstreckung .oeffentlich .patient true = .ja ∧ verwaltungsvollstreckung .oeffentlich .patient false = .offen ∧ verwaltungsvollstreckung .oeffentlich .dritter true = .offen ∧ verwaltungsvollstreckung .gemeinnuetzig .patient true = .offen := by decide

/-- § 32 Satz 1: Ist die Gebühr heute fällig? Sie wird es mit dem Tag der Vorschreibung.
    * @key 10010285/p32/t1/satz1 -/
def faellig (s : Spital) (vorschreibung heute : Datum) : Wertung :=
  if gebuehrenregelnGelten s then ofBool (Datum.le vorschreibung heute) else .offen

/-- § 32 Satz 2: Ende der sechs Wochen ab dem Fälligkeitstag. `r`: Regel für ein Ende an einem freien Tag, etwa § 903 ABGB. Weil nicht feststeht, ob sie hier gilt, ist das Ende zwischen dem gerechneten und dem verschobenen Tag offen. -/
def zinsenfreiBis (r : Regel) (vorschreibung : Datum) : Ende :=
  let ende := (vorschreibung.plusTage 42).toTag
  Ende.aus ende ((Fristfunktion.handlung r).ende argKalender ende).spaet

/-- § 32 Satz 2: Kann das Spital heute schon gesetzliche Verzugszinsen verrechnen?
    * @key 10010285/p32/t1/satz2 -/
def verzugszinsen (s : Spital) (r : Regel) (vorschreibung heute : Datum) : Wertung :=
  if gebuehrenregelnGelten s then ((zinsenfreiBis r vorschreibung).rechtzeitig heute.toTag).nicht else .offen

/-- **Verzugszinsen erst nach sechs Wochen:** Eine Rechnung vom Montag, 11. Jänner 2027 ist sofort fällig. Bis Montag, 22. Februar kostet das keine Zinsen, ab dem 23. kann das Spital sie verrechnen. -/
theorem verzugszinsen_nach_sechs_wochen :
    [Spital.oeffentlich, .gemeinnuetzig].all (fun s => verzugszinsen s .abgb903 ⟨2027, 1, 11⟩ ⟨2027, 2, 22⟩ == .nein && verzugszinsen s .abgb903 ⟨2027, 1, 11⟩ ⟨2027, 2, 23⟩ == .ja) = true ∧
    faellig .oeffentlich ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ = .ja ∧ faellig .oeffentlich ⟨2027, 1, 11⟩ ⟨2027, 1, 10⟩ = .nein ∧
    faellig .sonstigesPrivat ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ = .offen ∧ verzugszinsen .sonstigesPrivat .abgb903 ⟨2027, 1, 11⟩ ⟨2027, 2, 23⟩ = .offen := by decide +kernel

/-- **Ende am Sonntag:** Bei einer Rechnung vom Sonntag, 10. Jänner 2027 enden die sechs Wochen am Sonntag, 21. Februar. Ob der Montag noch zinsenfrei ist, ist offen. -/
theorem sechs_wochen_enden_am_sonntag :
    verzugszinsen .oeffentlich .abgb903 ⟨2027, 1, 10⟩ ⟨2027, 2, 21⟩ = .nein ∧ verzugszinsen .oeffentlich .abgb903 ⟨2027, 1, 10⟩ ⟨2027, 2, 22⟩ = .offen ∧ verzugszinsen .oeffentlich .abgb903 ⟨2027, 1, 10⟩ ⟨2027, 2, 23⟩ = .ja := by decide +kernel

end AustrianLawLean.KAKuG.Gebuehren
