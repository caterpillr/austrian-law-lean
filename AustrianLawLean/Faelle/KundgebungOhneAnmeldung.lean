import AustrianLawLean.VersG.Begriff
import AustrianLawLean.VersG.Anzeige
import AustrianLawLean.VersG.Untersagung
import AustrianLawLean.VersG.Ordnung
import AustrianLawLean.StGG.Art12
import AustrianLawLean.Faelle.Versammlung

/-!
# Fall 7.16: Kundgebung ohne Anmeldung (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keine
Entscheidung dazu. Er zeigt nur, wie `VersG.Begriff`, `VersG.Anzeige`, `VersG.Untersagung`, `VersG.Ordnung` und
`StGG.Art12` an einem Sachverhalt zusammenspielen. Alle Wertungen unten sind **Annahmen des Falls**, keine Aussagen
über die Rechtslage. Der Fall ergänzt Fall 7.2 (die untersagte Versammlung, `Faelle/Versammlung.lean`) und Fall 7.13
(die Einzelkundgebung, `Faelle/Einzelkundgebung.lean`): Dort geht es um die Untersagung einer angezeigten Versammlung
und um die Frage, ob überhaupt eine Versammlung vorliegt; hier um die **nicht angezeigte** Versammlung.

## Sachverhalt

Eine Bürgerinitiative ruft für Samstag, 11 Uhr, über soziale Netzwerke zu einer Kundgebung auf dem Hauptplatz einer
Bezirksstadt auf (Thema: ein geplanter Straßenbau). Es kommen 80 Menschen, jeder kann teilnehmen. Sie halten Reden, diskutieren
mit Passanten und tragen Plakate. Eine Anzeige bei der Bezirksverwaltungsbehörde wurde nicht erstattet. Um 11:20 Uhr löst ein
Behördenvertreter die Versammlung mit der Begründung auf, sie sei nicht angezeigt. Die Veranstalterin und ein Teilnehmer, der
beobachtet und gefilmt hat, bleiben noch am Platz.

Varianten: (B) Die Anzeige langte Donnerstag 10 Uhr ein (49 Stunden vorher); (B') sie langte Freitag 12 Uhr ein (23 Stunden
vorher). (C) Die Menschen kamen spontan nach einem Ereignis zusammen, eine fristgerechte Anzeige wäre ohne Gefährdung des
Zwecks unmöglich gewesen. (D) Während der Kundgebung werden Flaschen geworfen und Pyrotechnik gezündet
(gesetzwidrige Vorgänge). (E) Der Platz liegt 250 m vom Sitz des Landtags entfernt; der Landtag tagt gerade (Sondersitzung). (F) Es kommt zu
einer Bestrafung des Teilnehmers wegen der fehlenden Anzeige.

Ist die Auflösung zulässig, wer ist strafbar, und was folgt für Art 11 EMRK und Art 12 StGG?

## Was der Fall zeigt

* **Eine Versammlung mit Anzeigepflicht (`haupt_pflicht`):** Gemeinsames Wirken (Reden, Diskussion), Zugang für jedermann: allgemein
  zugängliche Versammlung, anzeigepflichtig nach § 2 Abs 1 VersG (Einordnung nach `Begriff.einordnen`).
* **Nur die Veranstalterin ist strafbar (`haupt_strafbar`):** Ohne Anzeige ist die Veranstalterin nach § 19 VersG strafbar,
  der Teilnehmer nicht (VwGH Ro 2024/01/0001); der Strafrahmen ist 720 Euro oder sechs Wochen Arrest.
* **Die versäumte Anzeige allein trägt die Auflösung nicht (`haupt_aufloesung`, `haupt_art11`):** Nach dem Wortlaut des § 13
  Abs 1 ist die Versammlung „zu untersagen und nach Umständen aufzulösen“; nach VfGH B2229/94 rechtfertigt der Anzeigemangel allein die Auflösung nicht; es muss hinzukommen, dass ohne die
  Maßnahme ein Schutzgut des Art 11 Abs 2 EMRK gefährdet wäre. Unter der Annahme, dass keines gefährdet ist (friedliche Versammlung, keine
  Gewalt), ist die Auflösung nach der Rechtsprechung nicht zulässig (`aufloesungNachRechtsprechung` = `nein`) und nach
  Art 11 EMRK unverhältnismäßig verletzt (`verletzt .unverhaeltnismaessig`); eine fehlende gesetzliche Grundlage nimmt das Modell
  nicht an, weil der Wortlaut des § 13 Abs 1 sie hergibt (**Lesart des Modells**; B2229/94 spricht nur davon, wann die
  Auflösung „gesetzmäßig“ ist; Fall 7.2, Variante C, rechnet ebenso: `bruecke_fall_7_2`).
* **Die Frist auf die Stunde (`variante_b`):** 49 Stunden vorher sind rechtzeitig, 23 Stunden nicht (§ 2 Abs 1: 48 Stunden). Eine
  rechtzeitige Anzeige macht den Veranstalter straflos (`angezeigt_nie_strafbar`) und die Auflösung nur wegen der Anzeige ist
  ohnehin nicht möglich; auch bei zu später Anzeige gilt die Wertung des Hauptfalls.
* **Spontanversammlung offen (`variante_c`):** Die fehlende Anzeige führt bei der Veranstalterin zu `offenSpontanversammlung`,
  weder „strafbar“ noch „straflos“ (keine Entscheidung gefunden). Die Auflösung bleibt davon unberührt: Auch die
  Spontanversammlung ist Versammlung im Sinn des VersG und des Art 11 EMRK (VfGH B2229/94).
* **Gesetzwidrige Vorgänge tragen die Auflösung (`variante_d`):** Nach § 13 Abs 2 kann auch eine gesetzmäßige Versammlung bei
  gesetzwidrigen Vorgängen aufgelöst werden; mit gefährdeter öffentlicher Sicherheit und notwendiger Auflösung ist der Eingriff gerechtfertigt.
  Ist die Notwendigkeit offen, ist das Ergebnis `offen`, nie „gerechtfertigt“.
* **Bannmeile (`variante_e`):** Unter freiem Himmel, 250 m vom Sitz und während der Sitzung ist die Versammlung nach § 7 VersG kraft
  Gesetzes verboten und ohne weitere Gründe aufzulösen (VfGH B1495/94, E102/2025), unabhängig davon, ob angezeigt wurde und ob ein
  Schutzgut gefährdet ist. Bei 301 m wäre das Verbot nicht anwendbar; dann gilt wieder der Maßstab des Hauptfalls.
* **Der Teilnehmer (`variante_f`):** Die bloße Teilnahme an einer nicht angezeigten Versammlung ist nicht strafbar; auch der Beobachter
  hat nach der Auflösung den Platz zu verlassen (§ 14 Abs 1, VfGH B1359/11): Die Verlassenspflicht trifft alle Anwesenden, die
  Strafbarkeit wegen des Nichtverlassens ist nicht modelliert.
* **Zwei Grundrechte (`haupt_beide_grundrechte`):** Für die österreichische Staatsbürgerin als Veranstalterin gilt Art 11 EMRK und
  Art 12 StGG; ein Drittstaatsangehöriger kann sich nur auf Art 11 EMRK berufen (VfGH B333/99).
* **Kernbereich (`kernbereich_aufloesung`):** Die Auflösung der Versammlung gehört zum Kernbereich; der VwGH ist nach den
  Rechtssätzen nicht zuständig (Art 133 Abs 5 B-VG), das Modell weist ihn nie als zuständig aus.

## Verwendete Normen

RIS, 11. Dezember 2026, CC BY 4.0. Wortlaut und Rechtsprechung stehen in den Modulen `VersG/Anzeige.lean` (§§ 2, 13, 14, 19),
`VersG/Untersagung.lean` (§§ 6, 15, 16, 17, 18), `VersG/Ordnung.lean` (§§ 7, 7a, 8 bis 12, 19a) und `StGG/Art12.lean` (Art 12 StGG,
Art 11 EMRK). Judikatur (in den Modulen zitiert): VfGH B2229/94 (Spontanversammlung, Anzeigemangel allein), B1495/94 und E102/2025
(Bannmeile), B1359/11 (Anwesende), B333/99 (Staatsbürgerschaft), E1446/2025 ua (ultima ratio; ebenso E118/2025), VwGH Ro 2024/01/0001 (Veranstalter),
Ra 2017/01/0359 (Spontanversammlung).

## Nicht modelliert

* Die Zuständigkeit der Behörde im Einzelnen (§ 16; `Untersagung.zustaendigeBehoerde` zeigt sie), die Maßnahmenbeschwerde gegen die
  Auflösung und ihre Frist, die Strafbarkeit des Nichtverlassens (§ 14 Abs 1 iVm § 19), das Filmen durch den Beobachter
  (Datenschutz, Persönlichkeitsrecht).
* Ob die Versammlung tatsächlich friedlich ist: eine Wertung des Falls; Gewalt der Teilnehmer nähme der Versammlung den
  Schutzbereich (Art 11 Abs 1 EMRK: „friedlich“).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.KundgebungOhneAnmeldung

open Grundlagen.Wertung VersG.Anzeige VersG.Untersagung EMRK.Eingriff StGG.Art12
open VersG.Begriff (Zusammenkunft Zugang einordnen)

/-- Die Zusammenkunft: 80 Menschen, gemeinsames Wirken durch Reden und Diskussion, Assoziation. -/
def kundgebung : Zusammenkunft := ⟨80, .manifestation, true⟩

/-- Zugang für jedermann: keine geladenen Gäste. -/
def offenerZugang : Zugang := ⟨false, false⟩

/-- Eine vollständige Anzeige, die `stunden` Stunden vor dem Beginn einlangt. -/
def anzeigeVor (stunden : Nat) : VersG.Anzeige.Anzeige :=
  { einlangen := 0, beginn := stunden * 60, schriftlich := true, zweckAngegeben := true, ortAngegeben := true,
    zeitAngegeben := true }

/-- Die Auflösung als Eingriff in Art 11 EMRK. Die Grundlage ist § 13 Abs 1 VersG (versäumte Anzeige: Tatsache), die Notwendigkeit
    ist das Ergebnis der Rechtsprechung (`aufloesungNachRechtsprechung`): Schutzgut gefährdet oder § 13 Abs 2. -/
def aufloesungSachverhalt (a : Aufloesung) : Sachverhalt Ziel :=
  { schutzbereich := .ja, eingriff := true, gesetzlicheGrundlage := Wertung.ofBool a.anzeigeMangel,
    ziel := some .oeffentlicheSicherheit, zielVerfolgt := .ja, verhaeltnismaessig := aufloesungNachRechtsprechung a }

/-- Hauptfall: nicht angezeigt; **Annahme des Falls:** friedlich, kein Schutzgut gefährdet, keine gesetzwidrigen Vorgänge, kein bedrohender
    Charakter. -/
def hauptfall : Aufloesung :=
  { anzeigeMangel := true, schutzgutGefaehrdet := .nein, gesetzwidrigeVorgaenge := .nein, bedrohenderCharakter := .nein }

/-- Der Hauptfall: allgemein zugängliche Versammlung, anzeigepflichtig. -/
theorem haupt_pflicht :
    einordnen {} kundgebung offenerZugang = .allgemeinZugaenglicheVersammlung ∧
    pflicht (einordnen {} kundgebung offenerZugang) {} = .anzeigepflichtig := by
  decide

/-- Nur die Veranstalterin ist strafbar (ohne Anzeige und ohne Spontanität); der Teilnehmer und der Beobachter nicht. Strafrahmen:
    720 Euro (72 000 Cent), 42 Tage. -/
theorem haupt_strafbar :
    anzeigeFolge .anzeigepflichtig none false {} .veranstalter = .strafbarNachParagraph19 ∧
    anzeigeFolge .anzeigepflichtig none false {} .teilnehmer = .nichtStrafbarWegenAnzeige ∧
    anzeigeFolge .anzeigepflichtig none false {} .beobachter = .nichtStrafbarWegenAnzeige ∧
    paragraph19.erlaubt 72000 = true ∧ paragraph19.erlaubt 72001 = false ∧ paragraph19.arrestHoechstensTage = 42 := by
  decide

/-- Die Auflösung nur wegen der fehlenden Anzeige: Nach dem Wortlaut zulässig, nach der Rechtsprechung nicht. -/
theorem haupt_aufloesung :
    massnahmeNachWortlaut ⟨true, false, false, false⟩ = true ∧
    massnahmeNachRechtsprechung ⟨true, false, false, false⟩ = false ∧
    aufloesungNachRechtsprechung hauptfall = .nein := by
  decide

/-- Der Eingriff ist nach Art 11 EMRK unverhältnismäßig: Die Grundlage (§ 13 Abs 1) besteht, die Notwendigkeit nicht. Wäre die Gefährdung eines
    Schutzguts offen, bliebe das Ergebnis offen. -/
theorem haupt_art11 :
    pruefe art11 (aufloesungSachverhalt hauptfall) = .verletzt .unverhaeltnismaessig ∧
    pruefe art11 (aufloesungSachverhalt { hauptfall with schutzgutGefaehrdet := .offen }) = .offen .verhaeltnismaessigkeit ∧
    pruefe art11 (aufloesungSachverhalt { hauptfall with schutzgutGefaehrdet := .ja }) = .gerechtfertigt := by
  decide

/-- Beide Grundrechte: Für die Staatsbürgerin ergeben Art 11 EMRK und Art 12 StGG dasselbe, für einen Drittstaatsangehörigen ist nur
    Art 11 EMRK einschlägig. -/
theorem haupt_beide_grundrechte :
    pruefeBeide true (aufloesungSachverhalt hauptfall) = ⟨.verletzt .unverhaeltnismaessig, .verletzt .unverhaeltnismaessig⟩ ∧
    pruefeBeide false (aufloesungSachverhalt hauptfall) = ⟨.verletzt .unverhaeltnismaessig, .nichtBetroffen⟩ := by
  decide

/-- Brücke zu Fall 7.2: Bei rechtzeitiger Anzeige, ohne strafgesetzwidrigen Zweck und ohne politische Tätigkeit von
    Drittstaatsangehörigen stimmt die gesetzliche Grundlage der Untersagung in Fall 7.2 mit der Grundlage nach
    `Untersagung.untersagung` überein: Der Fall wiederholt keine Wertung, sondern nutzt die Bausteine. -/
theorem bruecke_fall_7_2 (g : Wertung) :
    Faelle.Versammlung.gesetzlicheGrundlage { stundenVorherAngezeigt := 72, gefaehrdung := g } =
      (untersagung { zweckStrafgesetzwidrig := .nein, gefaehrdung := g,
                     politischeTaetigkeitDrittstaat := .nein }).alsGrundlage := by
  cases g <;> rfl

/-- Variante B: 49 Stunden vorher rechtzeitig, 23 Stunden zu spät. Bei rechtzeitiger Anzeige ist niemand wegen der Anzeige strafbar, bei zu später die
    Veranstalterin (und nur sie). -/
theorem variante_b :
    rechtzeitig false (anzeigeVor 49) = true ∧ rechtzeitig false (anzeigeVor 23) = false ∧
    anzeigeFolge .anzeigepflichtig (some (anzeigeVor 49)) false {} .veranstalter = .ordnungsgemaessAngezeigt ∧
    anzeigeFolge .anzeigepflichtig (some (anzeigeVor 23)) false {} .veranstalter = .strafbarNachParagraph19 ∧
    anzeigeFolge .anzeigepflichtig (some (anzeigeVor 23)) false {} .teilnehmer = .nichtStrafbarWegenAnzeige := by
  decide

/-- Variante C: Spontanversammlung. Die Strafbarkeit der Veranstalterin ist offen; die Auflösung wegen der Anzeige allein bleibt nach der
    Rechtsprechung unzulässig. -/
theorem variante_c :
    anzeigeFolge .anzeigepflichtig none false { fristgerechteAnzeigeUnmoeglich := true } .veranstalter =
      .offenSpontanversammlung ∧
    anzeigeFolge .anzeigepflichtig none false { fristgerechteAnzeigeUnmoeglich := true } .teilnehmer =
      .nichtStrafbarWegenAnzeige ∧
    aufloesungNachRechtsprechung hauptfall = .nein := by
  decide

/-- Variante D: Gesetzwidrige Vorgänge (§ 13 Abs 2): Die Auflösung ist nach der Rechtsprechung zulässig; ist der Eingriff notwendig, ist er
    gerechtfertigt, ist die Notwendigkeit offen, ist das Ergebnis offen. **Annahme des Falls:** Die Wertung `gesetzwidrigeVorgaenge` ist `ja`. -/
theorem variante_d :
    let d : Aufloesung := { hauptfall with gesetzwidrigeVorgaenge := .ja }
    aufloesungNachRechtsprechung d = .ja ∧
    pruefe art11 (aufloesungSachverhalt d) = .gerechtfertigt ∧
    pruefe art11 (aufloesungSachverhalt { d with gesetzwidrigeVorgaenge := .offen }) = .offen .verhaeltnismaessigkeit := by
  decide

/-- Variante E: Bannmeile. 250 m, während der Sitzung: Verbot nach § 7, Auflösung ohne weitere Gründe; bei 301 m kein Verbot (dann
    gilt der Maßstab des Hauptfalls). -/
theorem variante_e :
    let sitzung : VersG.Ordnung.Tagung := { beginn := 540, ende := 1020 }
    let samstag11Uhr := 660
    VersG.Ordnung.verbotNachParagraph7 true 250 sitzung samstag11Uhr = .ja ∧
    VersG.Ordnung.aufloesbar (VersG.Ordnung.verbotNachParagraph7 true 250 sitzung samstag11Uhr) hauptfall = .ja ∧
    VersG.Ordnung.verbotNachParagraph7 true 301 sitzung samstag11Uhr = .nein ∧
    VersG.Ordnung.aufloesbar (VersG.Ordnung.verbotNachParagraph7 true 301 sitzung samstag11Uhr) hauptfall = .nein := by
  decide

/-- Variante F: Der Teilnehmer ist nicht strafbar; die Verlassenspflicht trifft nach der Auflösung alle Anwesenden, auch den Beobachter. -/
theorem variante_f :
    anzeigeFolge .anzeigepflichtig none false {} .teilnehmer = .nichtStrafbarWegenAnzeige ∧
    verlassenspflicht true .teilnehmer = true ∧ verlassenspflicht true .beobachter = true ∧
    verlassenspflicht false .beobachter = false := by
  decide

/-- Die Auflösung gehört zum Kernbereich; der VwGH ist nie als zuständig ausgewiesen. -/
theorem kernbereich_aufloesung :
    kernbereich .aufloesungVersammlung = .ja ∧ vwghZustaendig .aufloesungVersammlung = .nein := by
  decide

end AustrianLawLean.Faelle.KundgebungOhneAnmeldung
