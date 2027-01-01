import AustrianLawLean.SbgArchivG.Schutzfrist
import AustrianLawLean.TirArchivG.Schutzfrist
import AustrianLawLean.VlbgArchivG.Schutzfrist

/-!
# Fragen: Archivgesetze Salzburg, Tirol und Vorarlberg

Beispielfragen an die Module `SbgArchivG.Schutzfrist`, `TirArchivG.Schutzfrist` und `VlbgArchivG.Schutzfrist`. Die Antworten gelten
im Modell (Fassung am 1. Januar 2027; Geltungsbeginn je Gesetz im Kopf des Moduls). Die Antwort „Das ist offen“ heißt: der Text oder
die Rechtslage lässt den Fall offen, oder eine Tatsache fehlt. Der Zugang ist hier nur dort geprüft, wo ein Datum entscheidet.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ArchivSbgTirVlbg

open AustrianLawLean.Grundlagen

/-- **Frage (Salzburg):** Sie wollen Akten einsehen, die das Salzburger Landesarchiv verwahrt und die am 1. Januar 2026
    zuletzt inhaltlich bearbeitet wurden. Sie enthalten keine besonderen Kategorien personenbezogener Daten und waren vor der Übergabe nicht öffentlich.
    Dürfen Sie am 1. Januar 2046 hinein?
    **Antwort:** Das ist offen: Nach § 4 Abs 1 und 2 Salzburger Archivgesetz läuft die Schutzfrist 20 Jahre ab der letzten
    inhaltlichen Bearbeitung. Am Jahrestag selbst entscheidet die Lesart, ab dem 2. Januar 2046 ist sie abgelaufen. -/
theorem frage_archiv_sbg_akte :
    SbgArchivG.lage SbgArchivG.beispielAkte ⟨2046, 1, 1⟩ = .offen ∧
    SbgArchivG.lage SbgArchivG.beispielAkte ⟨2046, 1, 2⟩ = .abgelaufen := by
  decide

/-- **Frage (Salzburg, Person):** Unterlagen über eine Person, die 1950 geboren ist und am 10. Mai 2010 gestorben ist, mit
    besonderen Kategorien personenbezogener Daten, zuletzt inhaltlich bearbeitet am 1. Januar 2026, vorher nicht öffentlich und ohne Zustimmung der Person.
    Ist die Schutzfrist am selben Tag abgelaufen?
    **Antwort:** Nein. Nach § 4 Abs 3 Salzburger Archivgesetz läuft die Schutzfrist bis zum Tod der Person, mindestens aber 20 Jahre; am 1. Januar 2026 ist sie nicht abgelaufen. Vorher kann Zugang nach dem Informationsfreiheitsgesetz bestehen (§ 5 Abs 1). -/
theorem frage_archiv_sbg_person :
    SbgArchivG.lage SbgArchivG.beispielBesonders ⟨2026, 1, 1⟩ = .laeuft ⟨2046, 1, 1⟩ ∧
    SbgArchivG.lage { SbgArchivG.beispielBesonders with tod := .nichtFeststellbar } ⟨2026, 1, 1⟩ = .laeuft ⟨2050, 1, 1⟩ := by
  decide

/-- **Frage (Tirol):** Akten wurden am 1. Januar 2026 zuletzt inhaltlich bearbeitet. Sie enthalten keine besonderen Kategorien
    personenbezogener Daten und waren vor der Übergabe nicht öffentlich. Dürfen Sie sie am 2. Januar 2046 einsehen?
    **Antwort:** Ja, die Schutzfrist nach § 9 Abs 1 und 2 Tiroler Archivgesetz ist dann abgelaufen; ob Sie tatsächlich einsehen dürfen, prüft das Archiv nach § 10 Abs 3 (Geheimhaltung, Verwaltungsaufwand, Konservierung), das ist hier nicht modelliert. Am 1. Januar 2046 selbst ist es offen, weil die Lesart den Jahrestag nicht eindeutig zuordnet. -/
theorem frage_archiv_tir_akte :
    TirArchivG.lage TirArchivG.beispielAkte ⟨2046, 1, 1⟩ = .offen ∧
    TirArchivG.lage TirArchivG.beispielAkte ⟨2046, 1, 2⟩ = .abgelaufen := by
  decide

/-- **Frage (Tirol, verstorben unbekannt):** Unterlagen über eine Person, die 1950 geboren ist und deren Todestag nicht feststellbar
    ist. Sie enthalten besondere Kategorien personenbezogener Daten. Sie wurden am 1. Januar 2026 zuletzt bearbeitet, waren nicht
    öffentlich, und die Person hat nicht zugestimmt. Ist die Schutzfrist am 1. Januar 2026 abgelaufen?
    **Antwort:** Nein: Nach § 9 Abs 3 Tiroler Archivgesetz endet die Schutzfrist bei unbekanntem Todestag 100 Jahre nach der Geburt, also nicht vor dem 1. Januar 2050. Vorher kommt Zugang nur in den Fällen des § 9 Abs 6 in Betracht, etwa nach dem Informationsfreiheitsgesetz, oder über eine Bewilligung nach § 10 Abs 4. -/
theorem frage_archiv_tir_person :
    TirArchivG.lage { TirArchivG.beispielBesonders with tod := .nichtFeststellbar } ⟨2026, 1, 1⟩ = .laeuft ⟨2050, 1, 1⟩ := by
  decide

/-- **Frage (Vorarlberg):** Sie möchten Akten einsehen, die ein ehemaliges Mitglied der Landesregierung an das Landesarchiv
    übergeben hat. Es ist seit dem 1. Juni 2010 ausgeschieden; die Übergabe war nach dem 4. September 2025. Dürfen Sie am
    1. Januar 2026 ohne Sonderfall zugreifen?
    **Antwort:** Das ist offen: Nach § 10 Abs 2 Vorarlberger Archivgesetz gilt für Funktionärsarchivgut der Zugang nach Abs 1 erst, wenn 20 Jahre seit dem Ausscheiden vergangen sind (hier am 1. Juni 2030). Bis dahin besteht ein Zugang, soweit keine Geheimhaltungsgründe im Sinn von Art 22a Abs 2 B-VG entgegenstehen; ohne solche Gründe besteht er schon jetzt. -/
theorem frage_archiv_vlbg_funktion :
    VlbgArchivG.zugriffFunktionaer ⟨2010, 6, 1⟩ ⟨2026, 1, 1⟩ false = .nurOhneGeheimhaltung := by
  decide

/-- **Frage (Vorarlberg, Übergabe vor der Novelle):** Dieselben Akten wurden vor dem 5. September 2025 übergeben. Welche Regel gilt
    für Ihren Zugang am 1. Januar 2026?
    **Antwort:** Das ist offen: Nach § 15 Abs 2 Vorarlberger Archivgesetz gilt für solches Archivgut die alte Fassung des § 10. Diese
    Fassung ist nicht gelesen, deshalb beantwortet das Modell die Frage nicht. Eine Beschwerde rügte die Regel als verfassungswidrig; das Landesverwaltungsgericht hat sie für gerechtfertigt gehalten. -/
theorem frage_archiv_vlbg_uebergabe :
    VlbgArchivG.zugriffFunktionaer ⟨2010, 6, 1⟩ ⟨2026, 1, 1⟩ true = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.ArchivSbgTirVlbg
