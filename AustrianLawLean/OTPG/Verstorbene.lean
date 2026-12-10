import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Auslegungsquellen

/-!
# Entnahme von Organen Verstorbener: Widerspruchslösung und Widerspruchsregister (§§ 5 bis 7 OTPG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Organtransplantationsgesetz (OTPG,
Gesetzesnummer 20008119): § 5 (`NOR40144654`), § 6 (`NOR40203870`), § 7 (`NOR40203871`). Spätere
Fassungen: `ris.py --datum 2028-01-01` liefert für § 5 dieselbe Dokumentnummer.

Zitate:
* **§ 5 Abs 1 OTPG:** „Es ist zulässig, Verstorbenen einzelne Organe zu entnehmen, um durch deren
  Transplantation das Leben eines anderen Menschen zu retten oder dessen Gesundheit wiederherzustellen.
  Die Beurteilung und Auswahl der Organe haben entsprechend dem Stand der medizinischen Wissenschaft zu
  erfolgen. Die Entnahme ist unzulässig, wenn den Ärztinnen/Ärzten eine Erklärung vorliegt, mit der
  die/der Verstorbene oder, vor deren/dessen Tod, ihr/sein gesetzlicher Vertreter eine Organspende
  ausdrücklich abgelehnt hat. Eine Erklärung liegt auch vor, wenn sie in dem bei der Gesundheit
  Österreich GmbH geführten Widerspruchsregister eingetragen ist. Die Entnahme darf nicht zu einer die
  Pietät verletzenden Verunstaltung der Leiche führen.“
* **§ 5 Abs 2 OTPG:** „Die Entnahme darf erst durchgeführt werden, wenn eine/ein zur selbständigen
  Berufsausübung berechtigte/berechtigter Ärztin/Arzt den eingetretenen Tod festgestellt hat. Diese
  Ärztin/Dieser Arzt darf weder die Entnahme noch die Transplantation durchführen. Sie/Er darf an diesen
  Eingriffen auch sonst nicht beteiligt oder durch sie betroffen sein.“
* **§ 5 Abs 3 OTPG:** „Die Entnahme darf nur in oder durch Entnahmeeinheiten vorgenommen werden, die die
  Voraussetzungen des § 16 Abs. 1 lit. a und c bis g des Bundesgesetzes über Krankenanstalten und
  Kuranstalten (KAKuG), BGBl. Nr. 1/1957, erfüllen.“
* **§ 6 Abs 1 OTPG:** „Das durch die Gesundheit Österreich GmbH geführte Widerspruchsregister (§ 5 Abs.
  1) dient dem Zweck, auf Verlangen von Personen, die eine Organspende ausdrücklich ablehnen, den
  Widerspruch gesichert zu dokumentieren, um eine Organentnahme wirksam zu verhindern.“
* **§ 6 Abs 2 Satz 2 OTPG:** „Die Erklärung ist von der Person, die eine Organspende ausdrücklich
  ablehnt, zu unterfertigen.“
* **§ 6 Abs 3 OTPG:** „Im Widerspruchsregister können folgende Daten der Person, die einen Widerspruch
  erklärt hat oder für die ein Widerspruch erklärt wurde, verarbeitet werden: Name, Geburtsdatum,
  Geschlecht, Sozialversicherungsnummer, Adresse, gegebenenfalls Name des gesetzlichen Vertreters.“
* **§ 6 Abs 4 OTPG:** „Über die erfolgte Eintragung wird durch die Gesundheit Österreich GmbH eine
  Eintragungsbestätigung ausgestellt. Der Widerspruch gegen eine Organentnahme und die damit verbundene
  Zustimmung zur Verarbeitung der Daten im Widerspruchsregister kann jederzeit schriftlich widerrufen
  werden. In diesem Fall ist die Eintragung unverzüglich zu löschen.“
* **§ 7 Abs 1 OTPG:** „Jede Entnahmeeinheit ist verpflichtet, vor einer Entnahme von Organen bei
  Verstorbenen durch eine Anfrage bei der Gesundheit Österreich GmbH sicherzustellen, dass keine
  Eintragung eines Widerspruchs im Widerspruchsregister vorliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 5. Dezember 2026 mit `ris.py judikatur "OTPG §5"` und `ris.py judikatur
"Organtransplantationsgesetz"` bei `Justiz`, `Vwgh` und `Vfgh`: jeweils 0 Treffer. Keine
Rechtsprechung im RIS; die Anwendungen unten sind **Anwendung des Wortlauts**, nicht Rechtsprechung.

**Gesetzesmaterialien** (Auslegungsquelle ohne Rang, `Grundlagen.Auslegungsquellen`, `Auslegungsart.materialien`): **ErläutRV 1935 BlgNR XXIV. GP** (`https://www.parlament.gv.at/dokument/XXIV/I/1935/fnameorig_271562.html`,
Erläuterungen zu § 5): „Die Widerspruchslösung, wonach eine Organentnahme zu Transplantationszwecken nach dem Tod
zulässig ist, sofern die/der Verstorbene oder deren/dessen gesetzlicher Vertreter ihr nicht zu Lebzeiten
widersprochen hat, findet ihre Rechtsgrundlage nun unverändert in § 5 Abs. 1. […] Allerdings besteht für die
Berücksichtigung weitergehender Wünsche oder Bedingungen kein Raum, da diese Bestimmung lediglich auf den Schutz
der Entscheidungsautonomie über die körperliche Integrität abzielt (vgl. Kopetzki, Organgewinnung, 236).“ Die
Erläuterungen nennen als Widersprechende nur die Verstorbene oder den Verstorbenen und den gesetzlichen Vertreter
zu Lebzeiten; Angehörige kommen nicht vor. Sie sagen aber nichts dazu, ob Angehörige eine mündliche Äußerung der
oder des Verstorbenen wirksam weitergeben können.

Abgefragt (Issue #47, Stand 9. 12. 2026): Vorgängerbestimmung § 62a KAKuG (NOR40096665, Fassung vom 20. 3. 2008 bis 13. 12. 2012)
wörtlich gelesen: Abs 1 Satz 2 „Die Entnahme ist unzulässig, wenn den Ärzten eine Erklärung vorliegt, mit der der Verstorbene oder, vor
dessen Tod, sein gesetzlicher Vertreter eine Organspende ausdrücklich abgelehnt hat.“ Auch dort kommen Angehörige nicht vor und es gibt
keine Regel zu Boten. OGD-API (Justiz, VwGH, VfGH) mit den Suchworten „Organentnahme Widerspruch“, „62a KAKuG“, „Organspende
Angehörige“ und „Widerspruchsregister“: je 0 Treffer. Landesverwaltungsgerichte: wenige Treffer, nach den Metadaten zu
Krankenanstaltsgebühren in Tirol. BVwG: 84 bzw. 28 Treffer für „Organentnahme Widerspruch“ und „Organspende Angehörige“, nur nach
den Metadaten gesichtet, Texte nicht gelesen. Keine Rechtsprechung und keine weiteren Materialien zum Boten-Fall gefunden.

**Informationsseite einer Behörde** (Auslegungsquelle ohne Rang, `Auslegungsart.informationsseite`; kein Gesetz, keine Rechtsprechung,
nicht bindend, Entscheidung vom 7. 12. 2026 zu #47): Das Bundesministerium für Arbeit,
Soziales, Gesundheit, Pflege und Konsumentenschutz schreibt auf `oesterreich.gv.at` (Seite „Widerspruch gegen
die Organspende“, `https://www.oesterreich.gv.at/themen/gesundheit/organtransplantation/3/Seite.2510007.html`,
letzte Aktualisierung 30. 7. 2026, am 6. 12. 2026 gelesen): „In Österreich wird ein Widerspruch gegen die
Organspende definiert als eine Erklärung der betroffenen Person, mit der sie die Organspende ausdrücklich
ablehnt. Diese Erklärung kann schriftlich ( z.B. ein im Ausweis mitgeführter Zettel) oder mündlich ( z.B.
bezeugt durch Angehörige) erfolgen.“ und: „Angehörige, die nicht gesetzlich zur Vertretung befugt sind, können
keinen rechtswirksamen Widerspruch erheben.“ sowie, davon zu unterscheiden, dass „die betroffene Person den
Widerspruch persönlich und ausdrücklich gegenüber einer/einem Angehörigen erklärt und diese/dieser Angehörige
den Widerspruch als Botin/Bote überbringt.“

## Befunde

* **Widerspruch geht vor (`widerspruch_geht_vor`):** Liegt ein wirksamer Widerspruch vor, ist die
  Entnahme unzulässig, was immer sonst erfüllt ist.
* **Angehörige kommen im Gesetz nicht vor (`angehoerige_ohne_wirkung`):** § 5 Abs 1 Satz 3
  nennt nur die Erklärung der oder des Verstorbenen und die des gesetzlichen Vertreters **vor** dem
  Tod. Eine nach dem Tod von Angehörigen erklärte Ablehnung ändert im Modell nichts. Das ist
  ein **Schluss aus dem Wortlaut und dem Schweigen** des Gesetzes (es sagt nicht ausdrücklich, dass
  Angehörige keine Rolle spielen; die Erläuterungen nennen als Widersprechende nur die Verstorbene oder den
  Verstorbenen und den gesetzlichen Vertreter zu Lebzeiten), ohne Rechtsprechung (RIS: keine Treffer); im selben Sinn die Informationsseite
  („Angehörige, die nicht gesetzlich zur Vertretung befugt sind, können keinen rechtswirksamen Widerspruch
  erheben“, „enge Widerspruchslösung“). Überbringen Angehörige eine
  mündliche Erklärung der oder des Verstorbenen als Botin oder Bote, ist es eine Erklärung der oder des
  Verstorbenen, die den Ärzten vorliegt (`muendliche_erklaerung_ueber_angehoerige`). **Diese Annahme ist gestützt nur auf eine
  Auslegungsquelle (Informationsseite des Ministeriums, siehe oben)**, nicht auf Wortlaut, Materialien oder Rechtsprechung
  (`boten_annahme_nur_auslegung`, `Grundlagen.Auslegungsquellen.Gruendung.nurAuslegung`); der Wortlaut des § 5 Abs 1 Satz 3 und die
  Erläuterungen sagen dazu nichts. Der Schluss, dass Angehörige selbst nichts bewirken, steht dagegen auf Wortlaut, Schweigen und
  Materialien (`angehoerige_annahme_nicht_nur_auslegung`). Nicht modelliert ist, wie die Ärztin oder der Arzt die Echtheit prüft.
* **Minderjährige (`vertreter_widerspruch_wirkt`):** Der Wortlaut nennt kein Mindestalter und
  schränkt den gesetzlichen Vertreter nicht auf Minderjährige ein. Nach dem Wortlaut wirkt die
  Erklärung des Vertreters vor dem Tod, wenn sie vorliegt oder eingetragen ist. Ob sie auch bei einer
  Volljährigen wirkt, deren Vertreter (Erwachsenenvertreter) sie abgegeben hat, ist offen (siehe
  „Nicht modelliert“); das Modell unterscheidet nicht nach Alter.
* **Das Register ersetzt nicht die Erklärung (`register_allein_kein_widerspruch`):** Eingetragen wird
  die Erklärung; ein Eintrag ohne Erklärung der oder des Verstorbenen oder des Vertreters macht im
  Modell keinen Widerspruch. Ist die Eintragung nach einem Widerruf gelöscht und liegt sonst nichts
  vor, gibt es keinen Widerspruch (`geloeschter_eintrag_kein_widerspruch`).
* **Zulässig nur mit allem (`zulaessig_nur_wenn`):** Das Modell nennt die Entnahme nur dann zulässig,
  wenn der Tod von einer unbeteiligten Ärztin festgestellt, die Registerabfrage erfolgt, die
  Entnahmeeinheit geeignet und der Zweck gegeben ist und es keinen Widerspruch gibt.
* **Patientenverfügung und Widerspruch:** Eine Patientenverfügung lehnt eine medizinische Behandlung ab
  (§ 2 Abs 1 PatVG, `PatVG/Patientenverfuegung.lean`); eine Organentnahme beim Verstorbenen ist keine
  Behandlung des Patienten. Das OTPG nennt die Patientenverfügung nicht. Anwendung des Wortlauts:
  Lehnt ein Schriftstück die Organspende **ausdrücklich** ab und liegt es den Ärzten vor, ist es eine
  „Erklärung“ im Sinn des § 5 Abs 1 Satz 3, gleich in welcher Form und ob die Patientenverfügung im
  Übrigen verbindlich oder nur beachtlich ist. Das Modell trennt beide: `Widerspruch` hat keinen Parameter für
  den Status nach PatVG (`PatVG.Patientenverfuegung.Status`); eine Patientenverfügung zählt nur, wenn
  man sie als Erklärung in `vomVerstorbenen` und `liegtAerztenVor` einträgt.

* **Wertung Entnahmeeinheit geeignet (AP 177):** Ob die Entnahmeeinheit die Voraussetzungen des § 16 Abs 1
  lit a und c bis g KAKuG erfüllt (§ 5 Abs 3), ist eine Wertung und seit AP 177 eine
  `Grundlagen.Wertung.Wertung` (`entnahmeeinheitGeeignet`, Voreinstellung `offen`, nicht `ja`). Bei `nein` ist
  die Entnahme unzulässig (`unzulaessigEntnahmeeinheit`); bei `offen` meldet `Entnahme.ergebnis`, wenn sonst
  nichts entgegensteht, ausdrücklich `entnahmeeinheitOffen` und nicht `zulaessig`. Eine andere Hürde, die
  unabhängig von der Wertung besteht, wird auch bei offener Wertung gemeldet: Widerspruch, Tod nicht
  festgestellt und beteiligter Feststeller stehen bei jeder Entscheidung gleich fest
  (`fruehe_huerde_bleibt`); sonst ist die Entnahme bei offener Wertung nie `zulaessig`
  (`offen_nie_zulaessig`).

**Annahmen:** Alle Fragen der Tatsachen (Tod festgestellt, Erklärung liegt vor)
sind Parameter; die Eignung der Entnahmeeinheit ist eine Wertung (`Wertung`). `zulaessig` heißt nur, dass keine der hier modellierten Hürden besteht, nicht,
dass das Organ medizinisch geeignet ist.

## Nicht modelliert

* Die Todesfeststellung selbst (Kriterien, etwa Hirntod): § 5 Abs 2 sagt nur, dass eine Ärztin oder
  ein Arzt „den eingetretenen Tod festgestellt hat“. Die Kriterien stehen nicht im OTPG.
* Wie die Ärztin oder der Arzt prüfen muss, ob eine überbrachte Erklärung echt ist und „vorliegt“ (Beweisfragen);
  dass eine mündliche, über Angehörige überbrachte Erklärung zählt, steht nur auf der Informationsseite (Auslegungsquelle ohne Rang).
* Wer „gesetzlicher Vertreter“ ist (Eltern, Erwachsenenvertreter) und ob dessen Widerspruch bei
  Volljährigen ohne Entscheidungsfähigkeit gilt; wer das Register-Formular unterfertigt, wenn ein
  Vertreter handelt (§ 6 Abs 2 Satz 2).
* Der übrige Inhalt von § 6 (Datensicherheit, Zugriffsrechte, Protokollierung), § 7 Abs 2 und 3,
  § 5 Abs 4 (Vorrang vor Gewebe), Beurteilung und Auswahl der Organe (§ 5 Abs 1 Satz 2), Organ- und
  Spendercharakterisierung (§ 11), Zuteilung (§ 10).
* Verwaltungsstrafen: `OTPG/Strafbestimmungen.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OTPG.Verstorbene

/-- Die Erklärungen zur Organspende, soweit sie nach § 5 Abs 1 und § 6 zählen können. -/
structure Widerspruch where
  /-- § 5 Abs 1 Satz 3: Die oder der Verstorbene hat eine Organspende ausdrücklich abgelehnt. -/
  vomVerstorbenen : Bool := false
  /-- § 5 Abs 1 Satz 3: Der gesetzliche Vertreter hat **vor** dem Tod eine Organspende ausdrücklich
      abgelehnt (etwa für ein minderjähriges Kind). -/
  vomVertreterVorTod : Bool := false
  /-- Angehörige lehnen nach dem Tod aus eigenem Willen ab. Der Wortlaut des § 5 Abs 1 Satz 3 nennt das
      nicht. Überbringen sie nur eine Erklärung der oder des Verstorbenen, ist das `vomVerstorbenen` mit
      `liegtAerztenVor`. -/
  vonAngehoerigen : Bool := false
  /-- § 5 Abs 1 Satz 3: Die Erklärung liegt den Ärztinnen und Ärzten vor (in jeder Form). -/
  liegtAerztenVor : Bool := false
  /-- § 5 Abs 1 Satz 4, § 6: Die Erklärung ist im Widerspruchsregister eingetragen (nach einem
      Widerruf nach § 6 Abs 4 ist die Eintragung gelöscht, also `false`). -/
  imRegister : Bool := false
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Satz 3 und 4: Ein Widerspruch wirkt, wenn ihn die oder der Verstorbene oder ihr oder
    sein gesetzlicher Vertreter vor dem Tod erklärt hat **und** die Erklärung den Ärzten vorliegt oder
    im Register eingetragen ist. -/
def Widerspruch.wirksam (w : Widerspruch) : Bool :=
  (w.vomVerstorbenen || w.vomVertreterVorTod) && (w.liegtAerztenVor || w.imRegister)

/-- Die Umstände einer geplanten Entnahme bei einer verstorbenen Person. -/
structure Entnahme where
  /-- Die Erklärungen zur Organspende. -/
  widerspruch : Widerspruch := {}
  /-- § 5 Abs 1 Satz 1: Zweck ist, das Leben eines anderen Menschen zu retten oder dessen
      Gesundheit wiederherzustellen. -/
  zweckRettung : Bool := true
  /-- § 5 Abs 2 Satz 1: Eine zur selbständigen Berufsausübung berechtigte Ärztin oder ein solcher
      Arzt hat den eingetretenen Tod festgestellt. -/
  todFestgestellt : Bool := false
  /-- § 5 Abs 2 Satz 2 und 3: Die feststellende Person führt weder Entnahme noch Transplantation
      durch und ist an diesen Eingriffen nicht beteiligt oder durch sie betroffen. -/
  feststellerUnbeteiligt : Bool := true
  /-- § 5 Abs 3: Die Entnahmeeinheit erfüllt die Voraussetzungen des § 16 Abs 1 lit a und c bis g
      KAKuG (Wertung; seit AP 177 `Wertung` mit Voreinstellung `offen`). -/
  entnahmeeinheitGeeignet : Grundlagen.Wertung.Wertung := .offen
  /-- § 7 Abs 1: Die Entnahmeeinheit hat bei der Gesundheit Österreich GmbH angefragt. -/
  registerAbgefragt : Bool := false
  /-- § 5 Abs 1 Satz 5: Die Entnahme führt zu einer die Pietät verletzenden Verunstaltung. -/
  verunstaltung : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Entnahme. -/
inductive Ergebnis where
  /-- Keine der modellierten Hürden besteht (nicht: das Organ ist medizinisch geeignet). -/
  | zulaessig
  /-- § 5 Abs 1 Satz 3 und 4: Ein wirksamer Widerspruch liegt vor. -/
  | unzulaessigWiderspruch
  /-- § 5 Abs 2 Satz 1: Der Tod ist nicht festgestellt. -/
  | unzulaessigTodNichtFestgestellt
  /-- § 5 Abs 2 Satz 2 und 3: Die feststellende Ärztin oder der Arzt ist beteiligt oder betroffen. -/
  | unzulaessigFeststellerBeteiligt
  /-- § 5 Abs 3: Die Entnahmeeinheit erfüllt die Voraussetzungen nicht. -/
  | unzulaessigEntnahmeeinheit
  /-- § 5 Abs 1 Satz 1: Es fehlt der Zweck der Lebensrettung oder Gesundheitswiederherstellung. -/
  | unzulaessigKeinZweck
  /-- § 5 Abs 1 Satz 5: Pietätverletzende Verunstaltung. -/
  | unzulaessigVerunstaltung
  /-- § 7 Abs 1: Die Registerabfrage fehlt; die Entnahmeeinheit verletzt ihre Pflicht. -/
  | registerNichtAbgefragt
  /-- § 5 Abs 3: Ob die Entnahmeeinheit geeignet ist, ist offen (Wertung `offen`); keine andere modellierte
      Hürde besteht. Weder zulässig noch unzulässig (AP 177). -/
  | entnahmeeinheitOffen
  deriving DecidableEq, Repr

/-- Prüfung in der Reihenfolge: Widerspruch, Todesfeststellung, Feststeller, Entnahmeeinheit, Zweck,
    Verunstaltung, Registerabfrage (§§ 5, 7). Die Reihenfolge ist eine Wahl des Modells; für
    `zulaessig` kommt es darauf nicht an (`zulaessig_nur_wenn`). Ist die Eignung der Entnahmeeinheit offen
    (Wertung `entnahmeeinheitGeeignet`) und besteht keine andere Hürde, ist das Ergebnis
    `entnahmeeinheitOffen`; besteht eine andere Hürde, wird sie gemeldet. -/
def Entnahme.ergebnis (e : Entnahme) : Ergebnis :=
  if e.widerspruch.wirksam then .unzulaessigWiderspruch
  else if !e.todFestgestellt then .unzulaessigTodNichtFestgestellt
  else if !e.feststellerUnbeteiligt then .unzulaessigFeststellerBeteiligt
  else if e.entnahmeeinheitGeeignet = .nein then .unzulaessigEntnahmeeinheit
  else if !e.zweckRettung then .unzulaessigKeinZweck
  else if e.verunstaltung then .unzulaessigVerunstaltung
  else if !e.registerAbgefragt then .registerNichtAbgefragt
  else if e.entnahmeeinheitGeeignet = .offen then .entnahmeeinheitOffen
  else .zulaessig

/-- Befund (§ 5 Abs 1 Satz 3): Ein wirksamer Widerspruch macht die Entnahme unzulässig. -/
theorem widerspruch_geht_vor (e : Entnahme) (h : e.widerspruch.wirksam = true) :
    e.ergebnis = .unzulaessigWiderspruch := by
  simp [Entnahme.ergebnis, h]

/-- Befund (Anwendung des Wortlauts): Eine nach dem Tod von Angehörigen erklärte Ablehnung ändert am
    Ergebnis nichts. -/
theorem angehoerige_ohne_wirkung (e : Entnahme) (b : Bool) :
    { e with widerspruch := { e.widerspruch with vonAngehoerigen := b } }.ergebnis = e.ergebnis := by
  simp [Entnahme.ergebnis, Widerspruch.wirksam]

/-- Zuordnung im Modell, **gestützt nur auf eine Auslegungsquelle** (Informationsseite des Ministeriums; keine Rechtsprechung, kein
    Wortlaut, keine Materialien; `boten_annahme_nur_auslegung`): Überbringen Angehörige die mündliche Erklärung der oder des
    Verstorbenen (Botin oder Bote), wird das als Erklärung der oder des Verstorbenen gezählt, die den Ärzten vorliegt; die eigene
    Ablehnung der Angehörigen (`angehoerige_ohne_wirkung`) wirkt nicht. Der Satz rechnet nur die Definition von
    `Widerspruch.wirksam` aus; dass die Botenschaft so zu zählen ist, steht allein auf der Informationsseite, der Satz belegt es
    nicht. -/
theorem muendliche_erklaerung_ueber_angehoerige :
    ({ vomVerstorbenen := true, liegtAerztenVor := true } : Widerspruch).wirksam = true ∧
    ({ vonAngehoerigen := true } : Widerspruch).wirksam = false := by
  decide

open AustrianLawLean.Grundlagen.Auslegungsquellen in
/-- Die Annahme hinter `muendliche_erklaerung_ueber_angehoerige`: Die Erklärung der oder des Verstorbenen, von Angehörigen als Boten
    überbracht, zählt. Stütze: allein die Informationsseite des Ministeriums (`Auslegungsart.informationsseite`). -/
def botenAnnahme : Annahme :=
  { bezeichnung := "OTPG § 5 Abs 1: Erklärung über Boten zählt", stuetzen := [.auslegung .informationsseite] }

open AustrianLawLean.Grundlagen.Auslegungsquellen in
/-- Die Annahme hinter `angehoerige_ohne_wirkung`: Angehörige können nicht selbst widersprechen. Stützen: Wortlaut des § 5 Abs 1
    Satz 3 (nennt nur die oder den Verstorbenen und den gesetzlichen Vertreter), Schluss aus dem Schweigen, Erläuterungen
    (Gesetzesmaterialien) und Informationsseite. -/
def angehoerigeAnnahme : Annahme :=
  { bezeichnung := "OTPG § 5 Abs 1: Angehörige ohne Wirkung",
    stuetzen := [.wortlaut, .schweigen, .auslegung .materialien, .auslegung .informationsseite] }

open AustrianLawLean.Grundlagen.Auslegungsquellen in
/-- **Ausweis:** Die Boten-Annahme beruht nur auf einer Auslegungsquelle; die Annahme, dass Angehörige selbst nichts bewirken,
    nicht. `ausgewiesen` listet nur die erste. Die Stützen in `botenAnnahme` und `angehoerigeAnnahme` sind die Angabe dieses Moduls
    (siehe die Doc-Texte oben); der Satz rechnet sie nur aus und prüft nicht, ob es weitere gibt. Die Informationsseite bindet weder Gerichte noch Rechtsunterworfene und hat keinen
    Rang (`auslegung_ohne_rang`). -/
theorem boten_annahme_nur_auslegung :
    botenAnnahme.gruendung = .nurAuslegung ∧ angehoerigeAnnahme.gruendung = .nichtNurAuslegung ∧
    ausgewiesen [botenAnnahme, angehoerigeAnnahme] = [botenAnnahme.bezeichnung] ∧
    (Grundlage.auslegung informationsseiteMinisterium).rang? = none ∧
    bindung informationsseiteMinisterium .gericht false false = .bindetNicht := by
  decide

open AustrianLawLean.Grundlagen.Auslegungsquellen in
/-- Gegenstück zu `boten_annahme_nur_auslegung`: Die Annahme „Angehörige ohne Wirkung“ ist nicht nur auf Auslegungsquellen
    gestützt. -/
theorem angehoerige_annahme_nicht_nur_auslegung : angehoerigeAnnahme.gruendung = .nichtNurAuslegung := by
  decide

/-- Befund: Auch bei einer minderjährigen Person wirkt die Erklärung des gesetzlichen Vertreters vor
    dem Tod, wenn sie im Register eingetragen ist. Der Wortlaut nennt kein Mindestalter. -/
theorem vertreter_widerspruch_wirkt (w : Widerspruch) (hv : w.vomVertreterVorTod = true)
    (hr : w.imRegister = true) : w.wirksam = true := by
  simp [Widerspruch.wirksam, hv, hr]

/-- Befund: Ein Registereintrag ohne Erklärung der oder des Verstorbenen oder des Vertreters vor dem
    Tod ist im Modell kein Widerspruch. -/
theorem register_allein_kein_widerspruch (w : Widerspruch) (h1 : w.vomVerstorbenen = false)
    (h2 : w.vomVertreterVorTod = false) : w.wirksam = false := by
  simp [Widerspruch.wirksam, h1, h2]

/-- Befund (§ 6 Abs 4): Nach dem Widerruf ist die Eintragung gelöscht. Liegt die Erklärung den Ärzten
    auch sonst nicht vor, gibt es keinen Widerspruch. -/
theorem geloeschter_eintrag_kein_widerspruch :
    ({ vomVerstorbenen := true, liegtAerztenVor := false, imRegister := false } : Widerspruch).wirksam
      = false := by
  decide

/-- Befund: Das Modell nennt die Entnahme nur dann zulässig, wenn es keinen Widerspruch gibt, der Tod
    von einer unbeteiligten Ärztin festgestellt ist, die Entnahmeeinheit geeignet ist, der Zweck
    gegeben ist, keine Verunstaltung eintritt und die Registerabfrage erfolgt ist. -/
theorem zulaessig_nur_wenn (e : Entnahme) (h : e.ergebnis = .zulaessig) :
    e.widerspruch.wirksam = false ∧ e.todFestgestellt = true ∧ e.feststellerUnbeteiligt = true ∧
    e.entnahmeeinheitGeeignet = .ja ∧ e.zweckRettung = true ∧ e.verunstaltung = false ∧
    e.registerAbgefragt = true := by
  unfold Entnahme.ergebnis at h
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  rename_i h1 h2 h3 h4 h5 h6 h7 h8
  cases hw : e.entnahmeeinheitGeeignet <;> simp_all

/-- Ein Fall, in dem alle Annahmen erfüllt sind: Der Tod ist festgestellt, die Registerabfrage ist
    erfolgt und es gibt keinen Widerspruch. -/
def ohneWiderspruch : Entnahme :=
  { todFestgestellt := true, registerAbgefragt := true, entnahmeeinheitGeeignet := .ja }

/-- Das Beispiel aus Issue #47 im Modell, beide Seiten: Überbringen Angehörige die mündliche Erklärung der oder des Verstorbenen als
    Boten (Zuordnung nur auf die Informationsseite gestützt, `boten_annahme_nur_auslegung`), ist die Entnahme unzulässig; erklären
    sie dagegen selbst nach dem Tod die Ablehnung, bleibt sie im Modell zulässig. -/
theorem boten_fall_entnahme :
    { ohneWiderspruch with widerspruch := { vomVerstorbenen := true, liegtAerztenVor := true } }.ergebnis
      = .unzulaessigWiderspruch ∧
    { ohneWiderspruch with widerspruch := { vonAngehoerigen := true, liegtAerztenVor := true } }.ergebnis
      = .zulaessig := by
  decide

/-- Nicht-Leerheit: Jeder Ausgang kommt vor. Angehörige allein hindern die Entnahme nicht; der
    Registereintrag und die Erklärung des Vertreters vor dem Tod hindern sie. -/
example :
    ohneWiderspruch.ergebnis = .zulaessig ∧
    { ohneWiderspruch with widerspruch := { vonAngehoerigen := true } }.ergebnis = .zulaessig ∧
    { ohneWiderspruch with widerspruch := { vomVerstorbenen := true, imRegister := true } }.ergebnis
      = .unzulaessigWiderspruch ∧
    { ohneWiderspruch with widerspruch := { vomVertreterVorTod := true, imRegister := true } }.ergebnis
      = .unzulaessigWiderspruch ∧
    { ohneWiderspruch with todFestgestellt := false }.ergebnis = .unzulaessigTodNichtFestgestellt ∧
    { ohneWiderspruch with feststellerUnbeteiligt := false }.ergebnis = .unzulaessigFeststellerBeteiligt ∧
    { ohneWiderspruch with entnahmeeinheitGeeignet := .nein }.ergebnis = .unzulaessigEntnahmeeinheit ∧
    { ohneWiderspruch with entnahmeeinheitGeeignet := .offen }.ergebnis = .entnahmeeinheitOffen ∧
    { ohneWiderspruch with zweckRettung := false }.ergebnis = .unzulaessigKeinZweck ∧
    { ohneWiderspruch with verunstaltung := true }.ergebnis = .unzulaessigVerunstaltung ∧
    { ohneWiderspruch with registerAbgefragt := false }.ergebnis = .registerNichtAbgefragt := by
  decide

/-! ## Offene Wertung: Eignung der Entnahmeeinheit (AP 177) -/

/-- **Satz (offene Wertung, AP 177):** Eine Hürde vor der Wertung (wirksamer Widerspruch, Tod nicht festgestellt,
    Feststeller beteiligt) steht bei jeder Entscheidung der Wertung `entnahmeeinheitGeeignet` gleich fest: Ist das
    Ergebnis eine dieser Hürden, bleibt es dasselbe, gleich welche Wertung (`ja`, `nein`, `offen`) eingesetzt wird. -/
theorem fruehe_huerde_bleibt (e : Entnahme) (w : Grundlagen.Wertung.Wertung)
    (h : e.ergebnis = .unzulaessigWiderspruch ∨ e.ergebnis = .unzulaessigTodNichtFestgestellt ∨
      e.ergebnis = .unzulaessigFeststellerBeteiligt) :
    { e with entnahmeeinheitGeeignet := w }.ergebnis = e.ergebnis := by
  unfold Entnahme.ergebnis at h ⊢
  have e1 : ({ e with entnahmeeinheitGeeignet := w } : Entnahme).widerspruch = e.widerspruch := rfl
  have e2 : ({ e with entnahmeeinheitGeeignet := w } : Entnahme).todFestgestellt = e.todFestgestellt := rfl
  have e3 : ({ e with entnahmeeinheitGeeignet := w } : Entnahme).feststellerUnbeteiligt =
      e.feststellerUnbeteiligt := rfl
  rw [e1, e2, e3]
  split <;> try rfl
  split <;> try rfl
  split <;> try rfl
  exfalso
  by_cases a : e.entnahmeeinheitGeeignet = .nein <;> by_cases b : e.zweckRettung = false <;>
    by_cases c : e.verunstaltung = true <;> by_cases d : e.registerAbgefragt = false <;>
    by_cases f : e.entnahmeeinheitGeeignet = .offen <;> simp_all

/-- **Satz (offene Wertung, AP 177):** Ist die Eignung der Entnahmeeinheit offen, ist die Entnahme nie `zulaessig`:
    Entweder besteht eine andere Hürde, oder das Ergebnis ist `entnahmeeinheitOffen`. -/
theorem offen_nie_zulaessig (e : Entnahme) (h : e.entnahmeeinheitGeeignet = .offen) :
    e.ergebnis ≠ .zulaessig := by
  intro hz
  have := (zulaessig_nur_wenn e hz).2.2.2.1
  rw [h] at this
  contradiction

/-- Beispiel (offene Wertung): Fehlt die Registerabfrage, ist die Entnahme gleich, ob die Entnahmeeinheit geeignet
    ist oder nicht, jedenfalls nicht zulässig; ein Widerspruch steht bei offener Wertung schon fest und bleibt bei
    jeder Entscheidung gleich (`fruehe_huerde_bleibt`). Ohne andere Hürde meldet das Modell `entnahmeeinheitOffen`. -/
theorem beispiel_wertung_offen :
    ({ ohneWiderspruch with entnahmeeinheitGeeignet := .offen }).ergebnis = .entnahmeeinheitOffen ∧
    ({ ohneWiderspruch with entnahmeeinheitGeeignet := .offen, registerAbgefragt := false }).ergebnis =
      .registerNichtAbgefragt ∧
    ({ ohneWiderspruch with
         entnahmeeinheitGeeignet := .offen,
         widerspruch := { vomVerstorbenen := true, liegtAerztenVor := true } }).ergebnis =
      .unzulaessigWiderspruch := by
  decide

example (w : Grundlagen.Wertung.Wertung) :
    ({ ohneWiderspruch with
         entnahmeeinheitGeeignet := w,
         widerspruch := { vomVerstorbenen := true, liegtAerztenVor := true } }).ergebnis =
      .unzulaessigWiderspruch :=
  fruehe_huerde_bleibt { ohneWiderspruch with
      widerspruch := { vomVerstorbenen := true, liegtAerztenVor := true } } w
    (Or.inl (by cases w <;> decide))

end AustrianLawLean.OTPG.Verstorbene
