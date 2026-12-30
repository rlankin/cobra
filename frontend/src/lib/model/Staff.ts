export type StaffRole = 'organizer' | 'administrator' | 'assistant';

export interface Staff {
	id: number;
	role: StaffRole;
	tournament_id: number;
	user_id: number;
	nrdb_username: string;
}
