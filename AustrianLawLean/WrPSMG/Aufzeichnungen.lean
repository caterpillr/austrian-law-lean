import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Pflanzenschutzmittelgesetz: Aufzeichnungen über die Anwendung (§ 5 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Wiener Pflanzenschutzmittelgesetz (Gesetzesnummer `20000418`), § 5 in der Fassung `LWI40018439`
(LGBl. Nr. 44/2026, seit 10. November 2026); davor `LWI40017157` (14. Dezember 2024 bis 9. November 2026, Inhalt und
drei Jahre im selben Wortlaut, ohne die Sätze zur Umwandlung).
§ 10b Abs 1 Z 3 und Abs 3 (`LWI40007430`) wirken auf die Aufbewahrung.

Zitate (wörtlich):
* **§ 5 Abs 2:** „Wer Pflanzenschutzmittel, die für die berufliche Verwenderin und den beruflichen Verwender zugelassen sind (§ 3
  Abs. 1), anwendet oder anwenden lässt, hat Aufzeichnungen zu führen“
* **§ 5 Abs 2 lit b:** „Ist eine flächenbezogene Aufwandmenge nicht vorgesehen, ist die verwendete Konzentration anzugeben. Eine
  Angabe zur Größe der behandelten Fläche ist in diesem Fall nicht erforderlich“
* **§ 5 Abs 2, Schluss:** „Diese Aufzeichnungen sind chronologisch zu führen und über zumindest drei Jahre lang aufzubewahren.“
  „müssen Aufzeichnungen, die vor dem 1. Jänner 2027 geführt wurden, nicht in das vorgeschriebene elektronische Format umgewandelt
  werden.“ „so sind sie spätestens bis zum 31. Jänner des auf das Jahr der Verwendung des Pflanzenschutzmittels folgenden Jahres in
  ein solches Format umzuwandeln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Spannungen

### Wien nennt „bis zum 31. Jänner“, die EU-Verordnung verlangt die Umwandlung davor
**Art:** Unionsrecht

**Wortlaut:** § 5 Abs 2 Wr. PSMG: „so sind sie spätestens bis zum 31. Jänner des auf das Jahr der Verwendung des
Pflanzenschutzmittels folgenden Jahres in ein solches Format umzuwandeln.“ (LWI40018439)

**Unionsrecht:** Art 3 Abs 3 der Durchführungsverordnung (EU) 2023/564 lässt längere Fristen als 30 Tage nur zu, wenn alle
Aufzeichnungen ‚vor dem 31. Januar des auf das Jahr der Verwendung des Pflanzenschutzmittels folgenden Jahres‘ elektronisch
vorliegen (CELEX 32023R0564).

**Modell:** bis 30. Jänner `ja`, am 31. Jänner `offen` (`umgewandeltRechtzeitig`, Beispiel zur Anwendung 2028).

## Geltungsbeginn

Die Aufbewahrung wird für Anwendungen ab dem 14. Dezember 2024 beantwortet, davor `offen`. Eine Eintragung vor der Anwendung
ist keine Aufzeichnung über sie; beide Funktionen geben dann `offen`. Die Sätze zur Umwandlung gelten seit
dem 10. November 2026: Was vor dem 1. Jänner 2027 eingetragen wurde, ist nach ihnen nicht umzuwandeln; für eine Anwendung vor dem
10. November 2026, die erst 2027 oder später eingetragen wird, ist die Frist `offen`.

## Rechtsprechung

Abgefragt im RIS (Titel „Wiener Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh, 29. 12. 2026; Suchworte zu Aufzeichnungen, Bescheinigung und Beschlagnahme bei Lvwg und Vwgh,
31. 12. 2026): keine Entscheidung mit diesem
Gesetz als Fundstelle.

## Lesarten

* **Drei oder sieben Jahre:** § 5 Abs 2 verlangt zumindest drei Jahre und nennt keinen Beginn. Bis zum dritten Jahrestag der
  Anwendung ist sicher aufzubewahren. § 10b Abs 3 verlangt für die Unterlagen nach § 10b Abs 1 Z 3 („wie beispielsweise
  Geschäftsaufzeichnungen, Lieferscheine, Rechnungen und Werbematerialien“) sieben Jahre; ob die Aufzeichnungen nach § 5 Abs 2
  darunter fallen, sagt das Gesetz nicht. Darum bis zum siebten Jahrestag der Eintragung `offen`, danach nicht.
* **31. Jänner:** siehe Spannungen. Fällt er auf einen freien Tag, bleibt auch der nächste Werktag `offen`. Salzburg und die
  Steiermark nennen den 30. Jänner als letzten Tag.
* **Ab 2030:** § 5 Abs 2 nennt keine Frist; es gelten die 30 Tage des Art 3 Abs 2 der Durchführungsverordnung (EU) 2023/564. Fällt
  der 30. Tag auf einen freien Tag, ist der nächste Werktag `offen`.
* **„geführt wurden“:** von der Umwandlung frei ist, was vor dem 1. Jänner 2027 eingetragen wurde.

## Befunde

* **Ohne flächenbezogene Aufwandmenge keine Flächengröße (`wien_konzentration_ohne_flaechengroesse`).**

## Nicht modelliert

* **§ 5 Abs 1 und 3:** zugelassene Mittel und Indikationen, Verbot von Rauchen, Essen und Trinken, Schutzausrüstung.
* **Durchführungsverordnung (EU) 2023/564:** weitere Angaben und Format.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p5/abs1: Zugelassene Mittel und Indikationen (Zulassung nach Unionsrecht).
* @nicht-modelliert p5/abs3: Verhalten bei der Anwendung.
* @nicht-modelliert p10b/abs1/satz1: Pflicht, den Aufsichtsorganen auf Aufforderung mitzuwirken.
* @nicht-modelliert p10b/abs1/z1: Auskunftspflicht.
* @nicht-modelliert p10b/abs1/z2: Zutritt und unentgeltliche Proben.
* @nicht-modelliert p10b/abs1/z3: Unterlagen zur Einsicht vorlegen und Abschriften liefern; gerechnet ist nur ihre Aufbewahrung nach Abs 3.
* @nicht-modelliert p10b/abs1/z4: Hilfeleistung und ortskundige Personen.
* @nicht-modelliert p10b/abs2: Pflichten auch bei Abwesenheit erfüllbar halten und Anordnungen umgehend folgen.
* @nicht-modelliert p10b/abs4: Selbst die Aufsichtsorgane und Betroffene verständigen, wenn Mittel nicht entsprechen oder Maßnahmen nach § 10c nötig sind.
-/

-- Modultabelle: § 5 Abs 2 Wr. PSMG (Aufzeichnungen: Inhalt, drei Jahre, elektronisches Format) | `wien_konzentration_ohne_flaechengroesse`

namespace AustrianLawLean.WrPSMG.Aufzeichnungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- Beginn der geltenden Fassung des § 5 (10. November 2026). -/
def geltungsbeginn : Datum := ⟨2026, 11, 10⟩

/-- Beginn der Fassung davor, mit denselben Sätzen zu Inhalt und Aufbewahrung (14. Dezember 2024). -/
def fruehereFassungAb : Datum := ⟨2024, 12, 14⟩

/-- **Wer Aufzeichnungen führen muss** (§ 5 Abs 2): wer ein für berufliche Verwender zugelassenes Mittel anwendet oder anwenden
    lässt.

@key p5/abs2/satz1 -/
def aufzeichnungspflichtig (fuerBeruflicheZugelassen wendetAn laesstAnwenden : Bool) : Bool :=
  fuerBeruflicheZugelassen && (wendetAn || laesstAnwenden)

/-- Die Angaben einer Aufzeichnung; alle Felder sagen, ob die Angabe dasteht. -/
structure Eintrag where
  /-- lit a: Handelsname, Pflanzenschutz-Registernummer und Schadfaktor. -/
  handelsname : Bool
  registernummer : Bool
  schadfaktor : Bool
  /-- lit b. -/
  flaechenbezeichnung : Bool
  flaechengroesse : Bool
  kulturpflanze : Bool
  /-- Tatsache: Sieht die Zulassung eine Aufwandmenge je Fläche vor? -/
  flaechenbezogeneMengeVorgesehen : Bool
  aufwandmenge : Bool
  konzentration : Bool
  /-- lit c. -/
  datum : Bool
  /-- lit d: vollständiger Name der beruflichen Verwenderin bzw. des beruflichen Verwenders. -/
  verwendername : Bool

/-- **Sind die Angaben nach § 5 Abs 2 lit a bis d vorhanden?** Was die Durchführungsverordnung (EU) 2023/564 darüber
    hinaus verlangt, prüft die Funktion nicht.

@key p5/abs2 -/
def Eintrag.vollstaendig (e : Eintrag) : Bool :=
  e.handelsname && e.registernummer && e.schadfaktor && e.flaechenbezeichnung && e.kulturpflanze && e.datum && e.verwendername &&
    (if e.flaechenbezogeneMengeVorgesehen then e.aufwandmenge && e.flaechengroesse else e.konzentration)

/-- **Muss am Tag `t` noch aufbewahrt werden?** Zumindest drei Jahre (§ 5 Abs 2); ob die sieben Jahre des § 10b Abs 3 gelten, ist
    offen. `eingetragen` ist der Tag der Eintragung. -/
def aufzubewahren (anwendung eingetragen t : Datum) : Wertung :=
  if Datum.lt anwendung fruehereFassungAb || Datum.lt eingetragen anwendung then .offen
  else if Datum.le t (anwendung.plusJahre 3) then .ja
  else if Datum.le t (eingetragen.plusJahre 7) then .offen
  else .nein

/-- **Muss eine Unterlage nach § 10b Abs 1 Z 3 am Tag `t` noch aufbewahrt werden?** Sieben Jahre (§ 10b Abs 3). Den Beginn
nennt das Gesetz nicht; bis zum siebenten Jahrestag des Entstehens sicher `ja`, danach `offen`.

@key 20000418/p10b/abs3 -/
def unterlageAufzubewahren (entstanden t : Datum) : Wertung :=
  if Datum.le t (entstanden.plusJahre 7) then .ja else .offen

/-- **Ist die Pflicht zur Umwandlung in das elektronische Format am Tag `t` noch nicht verletzt?** -/
def umgewandeltRechtzeitig (direktElektronisch : Bool) (anwendung eingetragen t : Datum) : Wertung :=
  if Datum.lt eingetragen anwendung then .offen
  else if Datum.lt eingetragen ⟨2027, 1, 1⟩ then .ja
  else if direktElektronisch then .ja
  else if Datum.lt anwendung geltungsbeginn then .offen
  else if anwendung.jahr < 2027 then .offen
  else if 2030 ≤ anwendung.jahr then Fristende.rechtzeitigMitOderOhneVerschiebung (anwendung.plusTage 30) t
  else
    let landesfrist := Fristende.rechtzeitigMitOderOhneVerschiebung ⟨anwendung.jahr + 1, 1, 31⟩ t
    if landesfrist = .ja ∧ Datum.lt ⟨anwendung.jahr + 1, 1, 30⟩ t then .offen else landesfrist

/-- Sieht die Zulassung keine Menge je Fläche vor, ändert die Angabe der Flächengröße nichts. -/
theorem wien_konzentration_ohne_flaechengroesse (e : Eintrag) (h : e.flaechenbezogeneMengeVorgesehen = false) (g : Bool) :
    ({ e with flaechengroesse := g } : Eintrag).vollstaendig = e.vollstaendig := by
  simp [Eintrag.vollstaendig, h]

/-- Muster: Eintrag mit Aufwandmenge je Fläche, alle Angaben vorhanden. -/
def musterEintrag : Eintrag := ⟨true, true, true, true, true, true, true, true, false, true, true⟩

/-- Muster ohne flächenbezogene Aufwandmenge: Konzentration statt Menge, ohne Flächengröße. -/
def musterKonzentration : Eintrag := ⟨true, true, true, true, false, true, false, false, true, true, true⟩

example : musterEintrag.vollstaendig = true ∧ ({ musterEintrag with flaechengroesse := false } : Eintrag).vollstaendig = false ∧
    ({ musterEintrag with registernummer := false } : Eintrag).vollstaendig = false ∧ musterKonzentration.vollstaendig = true ∧
    ({ musterKonzentration with konzentration := false } : Eintrag).vollstaendig = false ∧
    ({ musterEintrag with flaechenbezogeneMengeVorgesehen := false } : Eintrag).vollstaendig = false := by decide

example : ({ musterKonzentration with flaechengroesse := true } : Eintrag).vollstaendig = musterKonzentration.vollstaendig :=
  wien_konzentration_ohne_flaechengroesse musterKonzentration rfl true

example : aufzeichnungspflichtig true false true = true ∧ aufzeichnungspflichtig true true false = true ∧
    aufzeichnungspflichtig false true true = false ∧ aufzeichnungspflichtig true false false = false := by decide

/-- Anwendung am 1. Dezember 2026, Eintrag am 3. Dezember: drei Jahre. -/
example : aufzubewahren ⟨2026, 12, 1⟩ ⟨2026, 12, 3⟩ ⟨2029, 12, 1⟩ = .ja ∧
    aufzubewahren ⟨2026, 12, 1⟩ ⟨2026, 12, 3⟩ ⟨2029, 12, 3⟩ = .offen ∧
    aufzubewahren ⟨2026, 12, 1⟩ ⟨2026, 12, 3⟩ ⟨2033, 12, 3⟩ = .offen ∧
    aufzubewahren ⟨2026, 12, 1⟩ ⟨2026, 12, 3⟩ ⟨2033, 12, 4⟩ = .nein ∧
    aufzubewahren ⟨2026, 12, 1⟩ ⟨2026, 11, 30⟩ ⟨2027, 1, 1⟩ = .offen ∧
    aufzubewahren ⟨2024, 12, 13⟩ ⟨2024, 12, 13⟩ ⟨2027, 1, 1⟩ = .offen ∧
    aufzubewahren ⟨2024, 12, 14⟩ ⟨2024, 12, 14⟩ ⟨2027, 12, 14⟩ = .ja := by decide +kernel

/-- Anwendung 2028, auf Papier: bis 30. Jänner 2029 `ja`, am 31. `offen`, danach `nein`. -/
example : umgewandeltRechtzeitig false ⟨2028, 5, 2⟩ ⟨2028, 5, 2⟩ ⟨2029, 1, 30⟩ = .ja ∧
    umgewandeltRechtzeitig false ⟨2028, 5, 2⟩ ⟨2028, 5, 2⟩ ⟨2029, 1, 31⟩ = .offen ∧
    umgewandeltRechtzeitig false ⟨2028, 5, 2⟩ ⟨2028, 5, 2⟩ ⟨2029, 2, 1⟩ = .nein ∧
    umgewandeltRechtzeitig true ⟨2028, 5, 2⟩ ⟨2028, 5, 2⟩ ⟨2029, 2, 1⟩ = .ja ∧
    umgewandeltRechtzeitig false ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ ⟨2030, 1, 1⟩ = .ja ∧
    umgewandeltRechtzeitig false ⟨2026, 12, 31⟩ ⟨2027, 1, 2⟩ ⟨2030, 1, 1⟩ = .offen ∧
    umgewandeltRechtzeitig false ⟨2026, 11, 9⟩ ⟨2026, 11, 9⟩ ⟨2026, 11, 10⟩ = .ja ∧
    umgewandeltRechtzeitig false ⟨2026, 11, 9⟩ ⟨2027, 1, 2⟩ ⟨2028, 2, 1⟩ = .offen ∧
    umgewandeltRechtzeitig false ⟨2028, 5, 2⟩ ⟨2026, 5, 2⟩ ⟨2029, 3, 1⟩ = .offen := by decide +kernel

/-- Ab 2030 zählen 30 Tage: Anwendung am Freitag, 1. März 2030. -/
example : umgewandeltRechtzeitig false ⟨2030, 3, 1⟩ ⟨2030, 3, 1⟩ ⟨2030, 3, 29⟩ = .ja ∧
    umgewandeltRechtzeitig false ⟨2030, 3, 1⟩ ⟨2030, 3, 1⟩ ⟨2030, 4, 2⟩ = .nein := by decide +kernel

/-- Unterlagen: bis zum siebenten Jahrestag sicher `ja`, danach `offen`. -/
example : unterlageAufzubewahren ⟨2026, 7, 1⟩ ⟨2033, 7, 1⟩ = .ja ∧ unterlageAufzubewahren ⟨2026, 7, 1⟩ ⟨2033, 7, 2⟩ = .offen ∧
    unterlageAufzubewahren ⟨2026, 7, 1⟩ ⟨2032, 7, 2⟩ = .ja := by decide +kernel

end AustrianLawLean.WrPSMG.Aufzeichnungen
