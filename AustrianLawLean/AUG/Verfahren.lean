import AustrianLawLean.Grundlagen.Wertung

/-!
# Auslandsunterhaltsgesetz 2014 (AUG): Verfahrensweg, Verbesserung, Einbehalt, Verfahrenshilfe, Aufschub

Keine Rechtsauskunft. Siehe README.

## Zitierte Bestimmungen

Quelle: RIS, Bundesrecht, Auslandsunterhaltsgesetz 2014, Gesetzesnummer 20008846, Fassung in Kraft am 29. Dezember 2026.
CC BY 4.0. Dokumentnummern der geltenden Fassung: § 4 `NOR40162307`, § 8 `NOR40162311`, § 9 `NOR40194021`,
§ 10 `NOR40162313`, § 15 `NOR40162318`. Die Fassung von § 9 bis 31. August 2017 (`NOR40162312`) hat im Satz 6 des
Abs 2 denselben Wortlaut; geändert wurden dort nur Abs 1 und 3 (KindRückG 2017, § 19 Abs 6).

§ 4 Abs 1: „Ansprüche aus Unterhaltsbeziehungen kann eine Person (Antragsteller) gegen eine andere (Antragsgegner)
nach dem in diesem Bundesgesetz vorgesehenen Verfahren geltend machen, wenn“ […] „2. dies nach der EU-Unterhaltsverordnung,
dem New Yorker Unterhaltsübereinkommen oder dem Haager Unterhaltsübereinkommen vorgesehen ist.“

§ 8 Abs 1: „Lässt er diese Frist ungenützt verstreichen, so ist der Antrag von Amts wegen als zurückgenommen zu erklären.“

§ 8 Abs 1 Satz 3 erklärt § 17 Sätze 3 und 4 AußStrG für sinngemäß anwendbar. Satz 3 verlangt, dass die Aufforderung auf die
Rechtsfolge hinweist und wie eine Klage zugestellt wird (Wortlaut im Modul `AussStrG.Verfahrensfuehrung`). Satz 4
(Rechtsmittel) ist nicht modelliert.

§ 9 Abs 2 Satz 6: „Gehen Zahlungen des Schuldners ein, so dürfen höchstens 25 v. H. dieser Beträge zur Abdeckung der
Kosten des Vertreters einbehalten werden.“

§ 10 Abs 2: „In Verfahren über Unterhaltspflichten aus einer Eltern-Kind-Beziehung hat das Gericht einem im Ausland
aufhältigen Antragsteller nach § 6 Abs. 1, der das 21. Lebensjahr noch nicht vollendet hat, ohne Rücksicht auf seine
Einkommens- und Vermögensverhältnisse Verfahrenshilfe […] zu gewähren, sofern […]“

§ 15 Abs 2: „kann die Benachrichtigung um höchstens 90 Tage ab dem Tag, an dem die Informationen der ersuchten Zentralen
Behörde übermittelt wurden, aufgeschoben werden.“

## Geltungsbeginn

Das Gesetz gilt seit 1. August 2014 (§ 19 Abs 1). Für Ersuchen, die vor diesem Tag bei der Zentralen Behörde eingelangt
sind, gilt das frühere Auslandsunterhaltsgesetz (§ 19 Abs 5). Die Funktionen dieses Moduls sagen für solche Ersuchen
nichts: `verfahrensweg` gibt dann `none`, die übrigen Funktionen sind nur für Ersuchen ab diesem Tag gedacht.

## Rechtsprechung

Keine. Die RIS-Abfragen bei Justiz (Gesetzestitel „Auslandsunterhaltsgesetz“, Stichworte „Auslandsunterhalt“ und
‚Unterhaltsgesetz Verfahrenshilfe Gegenseitigkeit‘, je mit Entscheidungstexten) ergaben keine Treffer. Vwgh, Vfgh und Lvwg
sind für dieses Gesetz nicht abgefragt.

## Befunde

* Der Verfahrensweg nach § 4 Abs 1 hängt an einer Tatsache, die das Gesetz nicht selbst feststellt: ob der Staat des
  Antragsgegners nach der Verordnung nach Abs 3 als Gegenseitigkeitsstaat gilt. Das Modell verlangt diese Einordnung als
  Eingabe. ‚Kein Weg nach diesem Gesetz‘ heißt nicht ‚unzulässig‘: § 1 Abs 2 lässt unmittelbare Anträge unberührt.
* § 8 Abs 1 macht aus einer fehlenden Angabe nach fruchtlosem Fristablauf eine Zurücknahme von Amts wegen. Das Modell sagt
  `zurueckgenommen` nur, wenn die Frist angemessen war und die Aufforderung den Hinweis enthielt und wie eine Klage
  zugestellt wurde (§ 17 Satz 3 AußStrG); sonst `offen`.
* Der Einbehalt nach § 9 Abs 2 Satz 6 ist eine Obergrenze, kein fester Betrag. Das Modell rechnet in Cent ohne Rundung:
  bei 10,01 Euro Zahlungseingang sind 250 Cent innerhalb der Grenze, 251 Cent nicht. Innerhalb der Grenze heißt nicht, dass
  der Einbehalt auch sonst berechtigt ist (§ 9 Abs 2 Satz 5: bewilligte Verfahrenshilfe).

## Nicht modelliert

* § 1 (Anwendungsbereich, EU-Unterhaltsverordnung im Einzelnen), § 2 und § 3 (Aufgaben des Bundesministeriums für Justiz).
* § 4 Abs 2 (Behörde als Antragstellerin), Abs 3 (Inhalt der Gegenseitigkeitsverordnungen, Beschränkung auf bestimmte
  Ansprüche; die Voraussetzungen des Vollstreckens nach §§ 80 und 81 EO), Abs 4 (vorläufige Entscheidung als Antrag),
  Abs 5 (Teilstaaten).
* § 6 (Antragsarten) und § 7 (Inhalt und Form des Antrags, Abs 2 bis 6): Angabenkataloge ohne eigene Rechtsfolge im Modell.
* § 8 Abs 2 bis 4 (Prüfung der Gegenseitigkeitsanträge, Bestätigung, Übersetzung, Weiterleitung, Verfolgung).
* § 9 Abs 1 und 2 Satz 1 bis 5 und Abs 3 bis 6 (Vertretung durch den Bundesminister, Beigabe des Rechtsanwalts,
  Auszahlung, Berichtspflichten). Die Reihenfolge der Abzüge nach Satz 4 ist nicht modelliert.
* § 10 Abs 1, 3 und 4 (Verfahrenshilfe in Gegenseitigkeitsverfahren, bei ausländischer Verfahrenshilfe und Behörden des
  Anhangs X), § 11 (Verweis auf §§ 63 ff ZPO), § 12 (Vertretung ohne Vollmacht), § 13 (Sicherheitsleistung, Haftung für
  Gebühren, Gebührenfreiheit des Abs 3).
* § 14 (besondere Maßnahmen), § 15 Abs 1 (Auskunft über Beschäftigung und Versicherung), § 16 (Überweisung nach Art 10
  New Yorker Übereinkommen), § 17 (Rechtshilfe, Viermonatsfrist des Abs 2), § 18 (Bruchteilstitel).
* § 19 Abs 2 bis 6 (Übergang vom Auslandsunterhaltsgesetz 1990, Gegenseitigkeitsverordnungen), § 20 bis § 22 (Verweisungen,
  Vollziehung, Sprache).
* § 15 Abs 2: die Gefahr für die Durchsetzung ist eine Wertung; das Modell führt sie als Eingabe, nicht als Ergebnis.
* Angemessenheit der Verbesserungsfrist (§ 8 Abs 1) und Wertung ‚offenbar mutwillig oder aussichtslos‘ (§ 10 Abs 2): Eingaben.
* Frühjahr 2020: eine Unterbrechung der Verbesserungsfrist wird nicht gerechnet; ‚ungenützt verstrichen‘ ist die Eingabe samt ihr.
* § 17 Z 2 und die Viermonatsfrist der Rechtshilfe: berechenbar, in diesem Beitrag bewusst nicht modelliert.

## Stand der Suche

Die Abfrage nach ‚Auslandsunterhaltsgesetz‘ ergab keinen Rechtssatz. Es wurde nichts zu den Verordnungen nach § 4 Abs 3
abgefragt; sie sind keine Rechtsprechung, sondern Verordnungsrecht und stehen im RIS unter ihrem eigenen Titel.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 4, 8, 9, 10, 15 AUG | `uebereinkommen_immer_weg`, `grenze_10_01_euro`, `grenze_21_jahre`, `aufschub_91_offen`

namespace AustrianLawLean.AUG.Verfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Verfahrensweg nach § 4 Abs 1 -/

/-- Lage eines Beteiligten. Tatsache aus den Angaben des Antrags, nicht aus dem Gesetz: ob ein Staat nach der Verordnung
nach § 4 Abs 3 als Gegenseitigkeitsstaat gilt, gibt die Eingabe vor. -/
inductive Ort where
  | inland
  | gegenseitigkeitsstaat
  | sonstigerStaat
  deriving DecidableEq, Repr

/-- Eingaben für § 4 Abs 1. Alle Felder sind Tatsachen ohne Voreinstellung. `antragsgegner` steht für die Gerichtsbarkeit,
der der Antragsgegner unterliegt. -/
structure Lage where
  antragsteller : Ort
  antragsgegner : Ort
  /-- § 4 Abs 1 Z 2: EU-Unterhaltsverordnung, New Yorker oder Haager Übereinkommen sieht das Verfahren vor. -/
  uebereinkommen : Bool
  deriving DecidableEq, Repr

/-- Der Weg, auf dem nach diesem Gesetz vorgegangen werden kann. `beide`: Übereinkommen und Gegenseitigkeit stehen
gleichzeitig offen. -/
inductive Verfahrensweg where
  | uebereinkommen
  | gegenseitigkeit
  | beide
  | keinesDiesesGesetzes
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Z 1: Gegenseitigkeitsfall, Antragsteller im Inland und Antragsgegner unter der Gerichtsbarkeit eines
Gegenseitigkeitsstaats oder umgekehrt. -/
def gegenseitigkeitsfall (f : Lage) : Bool :=
  decide ((f.antragsteller = .inland ∧ f.antragsgegner = .gegenseitigkeitsstaat)
    ∨ (f.antragsteller = .gegenseitigkeitsstaat ∧ f.antragsgegner = .inland))

/-- § 4 Abs 1 mit § 19 Abs 5: Ersuchen ab 1. August 2014 (`nachStichtag = true`). Vor diesem Tag gibt es kein Ergebnis
nach diesem Modul (`none`). Übereinkommen (Z 2) und Gegenseitigkeit (Z 1) sind zwei Wege; beide können zugleich offen
stehen (`beide`). Welchen Weg der Antragsteller wählt, sagt das Modell nicht. Ist keiner der Wege gegeben, heißt das nur:
nicht nach diesem Gesetz. -/
def verfahrensweg (nachStichtag : Bool) (f : Lage) : Option Verfahrensweg :=
  if !nachStichtag then none
  else if f.uebereinkommen && gegenseitigkeitsfall f then some .beide
  else if f.uebereinkommen then some .uebereinkommen
  else if gegenseitigkeitsfall f then some .gegenseitigkeit
  else some .keinesDiesesGesetzes

/-- § 4 Abs 1 Z 1, erster Fall: Antragsteller im Inland, Antragsgegner unter der Gerichtsbarkeit eines Staates mit
Gegenseitigkeit. -/
example : verfahrensweg true { antragsteller := .inland, antragsgegner := .gegenseitigkeitsstaat, uebereinkommen := false }
    = some .gegenseitigkeit := by decide

/-- § 4 Abs 1 Z 1, zweiter Fall: Antragsteller in einem Gegenseitigkeitsstaat, Antragsgegner unter inländischer
Gerichtsbarkeit. -/
example : verfahrensweg true { antragsteller := .gegenseitigkeitsstaat, antragsgegner := .inland, uebereinkommen := false }
    = some .gegenseitigkeit := by decide

/-- Kein Übereinkommen und kein Gegenseitigkeitsfall: Antragsteller im Inland, Antragsgegner in einem Staat ohne
Verordnung. Das Ergebnis heißt nur, dass dieses Gesetz den Weg nicht bietet. -/
example : verfahrensweg true { antragsteller := .inland, antragsgegner := .sonstigerStaat, uebereinkommen := false }
    = some .keinesDiesesGesetzes := by decide

/-- Vor dem 1. August 2014 gibt dieses Modul kein Ergebnis. -/
example : verfahrensweg false { antragsteller := .inland, antragsgegner := .gegenseitigkeitsstaat, uebereinkommen := true }
    = none := by decide

/-- § 4 Abs 1 Z 1 verlangt eine Partei im Inland: zwei Gegenseitigkeitsstaaten allein bilden keinen Weg nach Z 1. -/
theorem zwei_auslaender_kein_gegenseitigkeitsweg :
    verfahrensweg true { antragsteller := .gegenseitigkeitsstaat, antragsgegner := .gegenseitigkeitsstaat, uebereinkommen := false }
      = some .keinesDiesesGesetzes := by decide

/-- Mit Übereinkommen steht immer ein Weg offen, unabhängig von den Orten. -/
theorem uebereinkommen_immer_weg (a g : Ort) :
    verfahrensweg true { antragsteller := a, antragsgegner := g, uebereinkommen := true } ≠ some .keinesDiesesGesetzes := by
  cases a <;> cases g <;> decide

/-- Übereinkommen und Gegenseitigkeitsfall zugleich: beide Wege offen. -/
example : verfahrensweg true { antragsteller := .inland, antragsgegner := .gegenseitigkeitsstaat, uebereinkommen := true }
    = some .beide := by decide

/-- Gegenseitigkeitsweg nur mit einer Partei im Inland (ohne Übereinkommen kein Weg für zwei Parteien im Ausland). -/
theorem gegenseitigkeit_braucht_inland (a g : Ort)
    (h : verfahrensweg true { antragsteller := a, antragsgegner := g, uebereinkommen := false } = some .gegenseitigkeit) :
    a = .inland ∨ g = .inland := by
  revert h
  cases a <;> cases g <;> decide

/-! ## Verbesserung des Antrags nach § 8 Abs 1 -/

inductive Verbesserung where
  | vollstaendig
  | zurueckgenommen
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 1 mit § 17 Satz 3 AußStrG: Fehlt eine notwendige Angabe, Erklärung oder Beilage und ist die Frist ungenützt
verstrichen, ist der Antrag zurückgenommen, wenn die Frist angemessen war, die Aufforderung den Hinweis auf die Rechtsfolge
enthielt und wie eine Klage zugestellt wurde. Fehlt eines davon oder läuft die Frist noch, ist das Ergebnis offen. -/
def verbesserung (fehlt fristVerstrichenUngenuetzt hinweisErteilt wieKlageZugestellt : Bool) (angemesseneFrist : Wertung) :
    Verbesserung :=
  if !fehlt then .vollstaendig
  else if fristVerstrichenUngenuetzt && hinweisErteilt && wieKlageZugestellt && decide (angemesseneFrist = .ja) then .zurueckgenommen
  else .offen

/-- Eine Zurücknahme setzt alle fünf Voraussetzungen voraus. -/
theorem zurueckgenommen_nur_bei_fehlen_und_verstrichener_frist (f v h z : Bool) (w : Wertung)
    (heq : verbesserung f v h z w = .zurueckgenommen) : f = true ∧ v = true ∧ h = true ∧ z = true ∧ w = .ja := by
  revert heq
  cases f <;> cases v <;> cases h <;> cases z <;> cases w <;> decide

example : verbesserung false false false false .offen = .vollstaendig := by decide
example : verbesserung true false true true .ja = .offen := by decide
example : verbesserung true true true true .ja = .zurueckgenommen := by decide
example : verbesserung true true false true .ja = .offen := by decide
example : verbesserung true true true false .ja = .offen := by decide
example : verbesserung true true true true .offen = .offen := by decide

/-! ## Einbehalt der Vertreterkosten aus Zahlungseingängen (§ 9 Abs 2 Satz 6) -/

/-- § 9 Abs 2 Satz 6: „höchstens 25 v. H. dieser Beträge“. Gilt für den nach § 9 Abs 2 beigegebenen Rechtsanwalt im Verfahren über einen Antrag aus dem Ausland (§ 9 steht unter „Behandlung von Anträgen aus dem Ausland“). Beträge in Cent. Die Grenze ist eine Obergrenze: `true` heißt nur,
dass sie nicht überschritten ist (ob sonst zum Einbehalt berechtigt wird, ist nicht geprüft). Die Zahl `einbehalt` liegt innerhalb, wenn 100 · einbehalt ≤ 25 · eingang gilt (Kreuzmultiplikation, ohne Rundung). -/
def einbehaltInnerhalbGrenze (eingang einbehalt : Nat) : Bool :=
  decide (100 * einbehalt ≤ 25 * eingang)

/-- Ausgewiesen: 100 Euro Zahlungseingang, 25 Euro liegen innerhalb der Grenze, 25,01 Euro nicht. -/
theorem grenze_100_euro :
    einbehaltInnerhalbGrenze 10000 2500 = true ∧ einbehaltInnerhalbGrenze 10000 2501 = false := by decide

/-- Ausgewiesen: 10,01 Euro Zahlungseingang, 250 Cent liegen innerhalb (25 % davon sind 250,25 Cent), 251 Cent nicht. -/
theorem grenze_10_01_euro :
    einbehaltInnerhalbGrenze 1001 250 = true ∧ einbehaltInnerhalbGrenze 1001 251 = false := by decide

/-- Der Einbehalt ist höchstens ein Viertel des Eingangs, für jeden Betrag. -/
theorem einbehalt_hoechstens_viertel (eingang e : Nat) (h : einbehaltInnerhalbGrenze eingang e = true) :
    4 * e ≤ eingang := by
  unfold einbehaltInnerhalbGrenze at h
  simp at h
  omega

/-! ## Verfahrenshilfe ohne Einkommensprüfung (§ 10 Abs 2) -/

/-- Eingaben für § 10 Abs 2. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Verfahrenshilfe where
  /-- Verfahren über Unterhaltspflichten aus einer Eltern-Kind-Beziehung. -/
  elternKind : Bool
  /-- Der Antragsteller ist der Berechtigte nach § 6 Abs 1 (nicht der Verpflichtete nach § 6 Abs 2). -/
  antragstellerNach6Abs1 : Bool
  /-- Vollendete Lebensjahre des Antragstellers (ganze Jahre, die der Text unterscheidet). -/
  vollendeteJahre : Nat
  /-- Der Antrag ist über die Zentrale Behörde eines Mitgliedstaats der EU oder eines Vertragsstaats des Haager
  Unterhaltsübereinkommens gestellt. -/
  ueberZentraleBehoerde : Bool
  /-- Der Antragsteller ist im Ausland aufhältig. -/
  imAuslandAufhaltig : Bool
  /-- Anerkennungs-, Vollstreckbarerklärungs- oder Vollstreckungsverfahren (§ 6 Abs 1 Z 1 und 2). -/
  anerkennungOderVollstreckung : Bool
  /-- Der Antrag ist offenbar mutwillig oder aussichtslos. -/
  offenbarMutwilligOderAussichtslos : Wertung

/-- § 10 Abs 2 allein. Die Verfahrenshilfe ohne Rücksicht auf Einkommen und Vermögen ist zu gewähren (`ja`), wenn alle genannten
Voraussetzungen vorliegen (hinreichende Bedingung nach dem „sofern“ des Textes). `nein` heißt nur: nicht nach Abs 2. Nicht
modelliert: die Gegenseitigkeitsverfahren nach Abs 1 (ohne Altersgrenze), Abs 4, die übrigen Voraussetzungen der §§ 63 ff ZPO.
Bei Anerkennung und Vollstreckung werden die Aussichten nicht geprüft; sonst ist „offenbar mutwillig oder aussichtslos“ eine
Wertung. -/
def ohneEinkommenspruefungNachAbs2 (f : Verfahrenshilfe) : Wertung :=
  if f.elternKind && f.antragstellerNach6Abs1 && decide (f.vollendeteJahre < 21) && f.ueberZentraleBehoerde
      && f.imAuslandAufhaltig then
    if f.anerkennungOderVollstreckung then .ja else
    match f.offenbarMutwilligOderAussichtslos with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen
  else .nein

/-- Beispiel: Kind im Ausland, Antrag über eine Zentrale Behörde, keine Aussichtslosigkeit. Das Alter ist der Parameter. -/
def beispielKind (jahre : Nat) : Verfahrenshilfe :=
  { elternKind := true, antragstellerNach6Abs1 := true, vollendeteJahre := jahre, ueberZentraleBehoerde := true,
    imAuslandAufhaltig := true, anerkennungOderVollstreckung := false, offenbarMutwilligOderAussichtslos := .nein }

/-- Beispiel: Anerkennungsverfahren mit offenbar aussichtslosem Antrag. -/
def beispielKindAnerkennung : Verfahrenshilfe :=
  { beispielKind 20 with anerkennungOderVollstreckung := true, offenbarMutwilligOderAussichtslos := .ja }

/-- Beispiel: Antrag im Erkenntnisverfahren, offenbar aussichtslos. -/
def beispielKindAussichtslos : Verfahrenshilfe :=
  { beispielKind 20 with offenbarMutwilligOderAussichtslos := .ja }

/-- Ausgewiesen: „das 21. Lebensjahr noch nicht vollendet hat“: 20 vollendete Jahre gehen, 21 nicht. -/
theorem grenze_21_jahre :
    ohneEinkommenspruefungNachAbs2 (beispielKind 20) = .ja ∧ ohneEinkommenspruefungNachAbs2 (beispielKind 21) = .nein := by
  decide

/-- Im Anerkennungs- und Vollstreckungsverfahren wird die Aussichtslosigkeit nicht geprüft. -/
theorem anerkennung_ohne_aussichtspruefung : ohneEinkommenspruefungNachAbs2 beispielKindAnerkennung = .ja := by
  decide

/-- Sonst schließt ein offenbar aussichtsloser Antrag die Einkommensfreiheit aus. -/
theorem aussichtslos_schliesst_aus : ohneEinkommenspruefungNachAbs2 beispielKindAussichtslos = .nein := by
  decide

example : ohneEinkommenspruefungNachAbs2 { beispielKind 20 with offenbarMutwilligOderAussichtslos := .offen } = .offen := by decide

/-! ## Aufschub der Benachrichtigung (§ 15 Abs 2) -/

/-- § 15 Abs 2: Die Benachrichtigung kann „um höchstens 90 Tage“ aufgeschoben werden, wenn die Gefahr für die
Geltendmachung besteht. `gefahr` ist eine Wertung (Prognose). `tage` zählt Kalendertage ab der Übermittlung (Annahme). Ob sich
die Höchstfrist verschiebt, wenn der 90. Tag auf ein Wochenende oder einen Feiertag fällt, sagt der Text nicht; weil die
Funktion kein Datum kennt, sind die Tage 91 bis 95 `offen`, außer die Gefahr fehlt. Fünf Tage
sind die längste Folge freier Tage nach § 33 Abs 2 AVG (Mittwoch, 24. Dezember, bis Sonntag, 28. Dezember, etwa 2025). -/
def aufschubErgebnis (gefahr : Wertung) (tage : Nat) : Wertung :=
  if tage ≤ 90 then gefahr
  else if tage ≤ 95 then (if gefahr = .nein then .nein else .offen)
  else .nein

/-- Ausgewiesen: am 90. Tag gilt die Wertung der Gefahr. -/
theorem aufschub_90_ja : aufschubErgebnis .ja 90 = .ja := by decide

/-- Ausgewiesen: am 91. und am 95. Tag ist wegen der möglichen Verschiebung offen, am 96. Tag `nein`. -/
theorem aufschub_91_offen : aufschubErgebnis .ja 91 = .offen ∧ aufschubErgebnis .ja 95 = .offen ∧
    aufschubErgebnis .ja 96 = .nein := by decide

example : aufschubErgebnis .offen 30 = .offen := by decide
example : aufschubErgebnis .nein 30 = .nein := by decide

/-- Ab dem 96. Tag ist jeder Ausgang der Gefahr `nein`. -/
theorem ueber_95_immer_nein (g : Wertung) (t : Nat) (h : 96 ≤ t) : aufschubErgebnis g t = .nein := by
  unfold aufschubErgebnis
  have h1 : ¬ t ≤ 90 := by omega
  have h2 : ¬ t ≤ 95 := by omega
  simp [h1, h2]

end AustrianLawLean.AUG.Verfahren
