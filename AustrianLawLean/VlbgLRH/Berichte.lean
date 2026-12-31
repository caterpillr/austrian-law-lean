import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberg, Landes-Rechnungshof: Berichts- und Veröffentlichungsfristen (§§ 5, 5a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (Gesetz über den Landes-Rechnungshof, Gesetzesnummer `20000030`).
§ 5 (`LVB40043825`) und § 5a (`LVB40043826`), beide seit 17. Jänner 2024 (Fassung LGBl. Nr. 3/2024). Die Vorfassungen
(1. Juli 2022 bis 16. Jänner 2024 und älter) sind nicht verglichen; die Funktionen antworten für ein
Ereignis vor dem 17. Jänner 2024 mit `offen`.

Zitate:
* **§ 5 Abs 2 Satz 1:** „Nach der Übermittlung an den Landtag hat der Landes-Rechnungshof den Bericht mindestens sechs Monate auf seiner
  Homepage im Internet zu veröffentlichen.“
* **§ 5 Abs 3:** „Enthält ein Bericht des Landes-Rechnungshofes Empfehlungen, … so hat der Rechtsträger, dem die geprüfte Stelle zuzurechnen
  ist, dem Landtag längstens zwölf Monate nach der Behandlung des Berichtes im Landtag zu berichten, welche Maßnahmen er getroffen hat.“
* **§ 5a Abs 2 Satz 1:** „Nach Übermittlung an den Bürgermeister, frühestens jedoch zwei Tage danach, hat der Landes-Rechnungshof den
  Bericht auch der Landesregierung und dem Landtag zu übermitteln …“
* **§ 5a Abs 3:** „Der Bürgermeister hat dafür zu sorgen, dass der Bericht in der Gemeindevertretung ohne unnötigen Aufschub, spätestens
  innerhalb von zwei Monaten ab der Übermittlung unter einem eigenen Tagesordnungspunkt behandelt wird.“
* **§ 5a Abs 4:** wie § 5 Abs 3, mit der Behandlung in der Gemeindevertretung als Beginn; Empfehlungen als Voraussetzung.

**Zählweise (Lesart).** Monate werden als Kalendermonate gezählt (`Datum.plusMonate`, Monatsende mit Klemmregel).

**Beginn (Lesart, wo der Text ihn nicht nennt).** § 5 Abs 3 und § 5a Abs 4 zählen ab der Behandlung, § 5a Abs 3 ab der Übermittlung. § 5 Abs 2
verlangt, den Bericht nach der Übermittlung „mindestens sechs Monate“ zu veröffentlichen; das Modell zählt die sechs Monate ab dem Tag, ab
dem der Bericht tatsächlich online steht (Eingabe), weil der Text die Dauer der Veröffentlichung verlangt.

**Verschiebung (offene Lesart).** Die Berichts- und Behandlungsfristen sind Höchstfristen; weder der Text noch ein Rechtssatz ordnet an, dass
ein Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt. Das Modell rechnet beide Enden
(`Fristende.rechtzeitigMitOderOhneVerschiebung`): bis zum rechnerischen Tag `ja`, nach dem verschobenen `nein`, dazwischen `offen`.

**Rechtsfolge.** Der Text nennt für die Berichtsfristen keine Folge. Das Gesetz verlangt nur, dass der Rechtsträger begründet, warum er
Empfehlungen nicht entsprochen hat (§ 5 Abs 3 Satz 2, § 5a Abs 4 Satz 2); das knüpft an das Nichtentsprechen, nicht an die Verspätung.
`nein` heißt deshalb: die Frist ist verstrichen.

**Antrag nach Art 67a Abs 3 Landesverfassung.** Bei einer Prüfung auf Antrag nach dieser Bestimmung ist die Übermittlung an Landesregierung
und Landtag gleichzeitig mit der nach § 5a Abs 1 vorzunehmen (§ 5a Abs 2 Satz 2). Das Modell prüft Gleichzeitigkeit (gleicher Tag wie
die Übermittlung an den Bürgermeister, Lesart). Ist die Antragslage offen, antwortet es `offen`.

## Rechtsprechung

Suche nach dem Titel ‚Gesetz über den Landes-Rechnungshof‘ im RIS (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz. Die Zählweise und die
Verschiebung sind Lesarten, keine Auslegung aus der Rechtsprechung.

## Geltungsbeginn

Die Funktionen rechnen mit der Fassung seit 17. Jänner 2024 (`fassungStichtag`). Maßgeblich ist der Tag des Ereignisses, auf das die
Frist anknüpft (Behandlung, Übermittlung, Entfernung), nicht der Tag der Prüfung: eine Prüfung 2023 mit Behandlung im Februar 2024 wird
nach der Fassung ab 2024 gerechnet. Ein Ereignis vor dem 17. Jänner 2024 ist `offen`. Eine Eingabe, die vor ihrem Anknüpfungstag liegt
(Entfernung vor der Übermittlung, Landtag vor dem Bürgermeister), ist unmöglich und ergibt `offen`.

## Befunde

* **Die Veröffentlichungsdauer ist ein Mindestmaß, keine Obergrenze:** Vor dem Tag, der sechs Monate nach Beginn der Veröffentlichung ist, ist die
  Entfernung `nein`; am Tag selbst `offen` (Lesart zur Zählweise), danach `ja` (`veroeffentlichungMindestens`).
* **Zwei Tage zwischen Gemeinde und Landtag:** Der Bericht über eine Gemeindeprüfung darf den Landtag frühestens zwei Tage nach dem
  Bürgermeister erreichen (`landtagNachBuergermeister`). Bei einem Antrag nach Art 67a Abs 3 Landesverfassung gilt die Gleichzeitigkeit.
* **Fristen ohne Folge:** Die Zwölf-Monats-Frist bindet den Rechtsträger, die Zwei-Monats-Frist den Bürgermeister (Behandlung in der
  Gemeindevertretung). Keine Frist nennt eine Folge; die Funktionen antworten nur, ob die Frist eingehalten wurde.

## Nicht modelliert

* § 1 bis § 4: Zweck, Befugnisse, Grundsätze, Sachverständige. § 4 Abs 3 (Verwaltungsübertretung, Geldstrafe bis 5 000 Euro): Strafdrohung
  ohne Rechenregel; VStG § 31 (Verfolgungsverjährung) wird nicht gerechnet.
* § 5 Abs 1 und § 5a Abs 1: Übermittlung, Äußerung des Rechtsträgers (Tatsachen, keine Frist). § 5a Abs 1 Satz 3: vertrauliche Behandlung
  des Berichts bis zur Veröffentlichung, bei Verstößen § 99 Abs 2 lit b Gemeindegesetz sinngemäß; keine Frist, aber eine Folge: nicht gerechnet.
* § 5a Abs 2 Satz 1: sechs Monate Veröffentlichung nach der Übermittlung an den Bürgermeister. Der Beginn (Bürgermeister oder Landtag)
  ist im Text nicht eindeutig; deshalb nicht gerechnet.
* § 5a Abs 3: „ohne unnötigen Aufschub“ und „unter einem eigenen Tagesordnungspunkt“ sind nicht gerechnet; geprüft wird nur die
  Zwei-Monats-Grenze.
* § 6: Ausstattung, Bedarfsbekanntgabe bis 1. Juni und 1. Juli (Ordnungsfristen ohne Rechtsfolge).
* § 7: Ausschreibung und Anhörung vor der Wahl des Direktors.
* § 8 bis § 13: Stellung und Aufgaben des Direktors, Bezug (§ 9: 8 000 Euro; Betrag nicht gerechnet, Anpassung nicht geprüft),
  Vertretung, Bedienstete, Unvereinbarkeit, Begriffsverwendung.
* § 14: Inkrafttreten der Novelle 2022 (1. Juli 2022); für die Fassung ab 2024 ohne Wirkung.

## Übergangsbestimmungen

Das Gesetz enthält für die Fassung ab 17. Jänner 2024 keine Übergangsbestimmung, die eine Frist verlängert. Ein Ereignis vor dem
17. Jänner 2024 wird mit diesen Funktionen nicht gerechnet, sondern `offen`.
-/

-- Modultabelle: §§ 5, 5a Landes-Rechnungshof Vorarlberg (Berichtspflichten, Veröffentlichung, Zwei-Tage- und Zwei-Monats-Frist, Zwölf-Monats-Frist) | `beispiel_vlrh_veroeffentlichung`, `beispiel_vlrh_landtag_zwei_tage`, `beispiel_vlrh_bericht_zwoelf`, `beispiel_vlrh_gemeinde_zwei_monate`

namespace AustrianLawLean.VlbgLRH.Berichte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die geltenden Fassungen von § 5 und § 5a gelten seit dem 17. Jänner 2024 (`LVB40043825`, `LVB40043826`). Davor `offen`. -/
def fassungStichtag : Datum := ⟨2024, 1, 17⟩

/-- § 5 Abs 2 Satz 1: Der Bericht ist „mindestens sechs Monate“ auf der Homepage zu veröffentlichen. `beginn` ist nach der Lesart der Tag, ab dem
er online steht; `entfernung` der Tag, an dem er von der Homepage genommen wird. `nein`: vor dem Tag sechs Monate später; `offen`: am Tag
selbst (Zählweise, Lesart); `ja`: danach. Eine Entfernung vor dem Beginn ist unmöglich (`offen`). Stelle: § 5 Abs 2 Satz 1. -/
def veroeffentlichungMindestens (beginn entfernung : Datum) : Wertung :=
  if Datum.lt beginn fassungStichtag || Datum.lt entfernung beginn then .offen
  else
    let ende := beginn.plusMonate 6
    if Datum.lt entfernung ende then .nein
    else if Datum.lt ende entfernung then .ja
    else .offen

/-- § 5 Abs 3 und § 5a Abs 4 Satz 1: Der Rechtsträger berichtet dem Landtag (§ 5 Abs 3) bzw. dem Landes-Rechnungshof (§ 5a Abs 4)
„längstens zwölf Monate nach der Behandlung des Berichtes“ im Landtag bzw. in der Gemeindevertretung (`behandlung`). Die Pflicht besteht
nur, wenn der Bericht Empfehlungen enthält (`empfehlungen`, Tatsache). Ohne Empfehlungen oder bei offener Lage ist die Antwort `offen`:
die Funktion rechnet die Pflicht nicht, sie stellt nur die Frist fest. Eine Meldung vor der Behandlung ist unmöglich (`offen`).
Stelle: § 5 Abs 3; § 5a Abs 4. -/
def rechtstraegerBericht (empfehlungen : Wertung) (behandlung meldung : Datum) : Wertung :=
  if empfehlungen ≠ .ja then .offen
  else if Datum.lt behandlung fassungStichtag || Datum.lt meldung behandlung then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (behandlung.plusMonate 12) meldung

/-- § 5a Abs 3: Die Gemeindevertretung behandelt den Bericht „spätestens innerhalb von zwei Monaten ab der Übermittlung“ an den
Bürgermeister (`uebermittlung`). Der Bürgermeister hat dafür zu sorgen; eine Folge nennt der Text nicht. Nur die Zwei-Monats-Grenze
wird gerechnet (ohne unnötigen Aufschub nicht). Stelle: § 5a Abs 3. -/
def gemeindeBehandlung (uebermittlung behandlung : Datum) : Wertung :=
  if Datum.lt uebermittlung fassungStichtag || Datum.lt behandlung uebermittlung then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (uebermittlung.plusMonate 2) behandlung

/-- § 5a Abs 2 Satz 1 und 2: Die Übermittlung an Landesregierung und Landtag erfolgt „frühestens jedoch zwei Tage“ nach der Übermittlung an
den Bürgermeister (`buergermeister`). Erfolgte die Prüfung auf Antrag nach Art 67a Abs 3 Landesverfassung (`antrag67a` ja), ist sie
gleichzeitig mit der Übermittlung nach Abs 1 zu erfolgen: Lesart, gleicher Tag. Ist die Antragslage offen, antwortet die Funktion `offen`.
Stelle: § 5a Abs 2 Satz 1 und 2. -/
def landtagNachBuergermeister (buergermeister landtag : Datum) (antrag67a : Wertung) : Wertung :=
  if Datum.lt buergermeister fassungStichtag || Datum.lt landtag buergermeister then .offen
  else match antrag67a with
    | .nein => if Datum.lt landtag (buergermeister.plusTage 2) then .nein else .ja
    | .ja => if Datum.lt buergermeister landtag || Datum.lt landtag buergermeister then .nein else .ja
    | .offen => .offen

/-- **Beispiel (Veröffentlichung):** Der Bericht steht seit 31. August 2026 online. Sechs Monate später fehlt der 31. Februar; der früheste Tag ist
Sonntag, 28. Februar 2027. Am 27. Februar ist die Entfernung zu früh, am 28. Februar gilt die Zählweise als offen, ab 1. März ist sie
zulässig. -/
theorem beispiel_vlrh_veroeffentlichung :
    veroeffentlichungMindestens ⟨2026, 8, 31⟩ ⟨2027, 2, 27⟩ = .nein ∧
      veroeffentlichungMindestens ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = .offen ∧
      veroeffentlichungMindestens ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ = .ja := by
  decide +kernel

/-- **Beispiel (zwei Tage):** Der Bürgermeister erhält den Bericht am Montag, 4. Mai 2026. Der Landtag darf ihn am 5. Mai nicht
erhalten, frühestens am 6. Mai. Bei einem Antrag nach Art 67a Abs 3 muss die Übermittlung am selben Tag erfolgen. -/
theorem beispiel_vlrh_landtag_zwei_tage :
    landtagNachBuergermeister ⟨2026, 5, 4⟩ ⟨2026, 5, 5⟩ .nein = .nein ∧
      landtagNachBuergermeister ⟨2026, 5, 4⟩ ⟨2026, 5, 6⟩ .nein = .ja ∧
      landtagNachBuergermeister ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ .ja = .ja ∧
      landtagNachBuergermeister ⟨2026, 5, 4⟩ ⟨2026, 5, 6⟩ .ja = .nein ∧
      landtagNachBuergermeister ⟨2026, 5, 4⟩ ⟨2026, 5, 6⟩ .offen = .offen := by
  decide +kernel

/-- **Beispiel (zwölf Monate):** Behandlung am 10. März 2026, Empfehlungen im Bericht. Die Meldung ist am 10. März 2027 (Mittwoch) noch
rechtzeitig, am 11. März nicht. Ohne Empfehlungen rechnet die Funktion keine Pflicht (`offen`). -/
theorem beispiel_vlrh_bericht_zwoelf :
    rechtstraegerBericht .ja ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
      rechtstraegerBericht .ja ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ = .nein ∧
      rechtstraegerBericht .nein ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ = .offen := by
  decide +kernel

/-- **Beispiel (Wochenende):** Übermittlung am 1. Juni 2026. Zwei Monate später ist der 1. August, ein Samstag: bis dahin `ja`, am Montag,
3. August, `offen` (Verschiebung nicht angeordnet), am 4. August `nein`. -/
theorem beispiel_vlrh_gemeinde_zwei_monate :
    gemeindeBehandlung ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ = .ja ∧
      gemeindeBehandlung ⟨2026, 6, 1⟩ ⟨2026, 8, 3⟩ = .offen ∧
      gemeindeBehandlung ⟨2026, 6, 1⟩ ⟨2026, 8, 4⟩ = .nein := by
  decide +kernel

end AustrianLawLean.VlbgLRH.Berichte
